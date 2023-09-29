From: "Half Drie" <halfdrie@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stash: init package and module at 0.22.1
Date: Fri, 29 Sep 2023 12:41:24 +0000
Message-ID: <258030.patch.fceab39de220@nixpkgs.nixlore.dev>
In-Reply-To: <258030@nixpkgs.nixlore.dev>
References: <258030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258030/commits/fceab39de220ed331588ed2472c8de39b5c6e13e
X-GitHub-Login: halfdrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/services/web-apps/stash.nix |  95 +++++++++++++++++++
 nixos/tests/all-tests.nix                 |   1 +
 nixos/tests/stash.nix                     |  23 +++++
 pkgs/servers/stash/default.nix            | 110 ++++++++++++++++++++++
 pkgs/servers/stash/update.sh              |  26 +++++
 pkgs/top-level/all-packages.nix           |   2 +
 7 files changed, 258 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/stash.nix
 create mode 100644 nixos/tests/stash.nix
 create mode 100644 pkgs/servers/stash/default.nix
 create mode 100755 pkgs/servers/stash/update.sh

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4e2275cc661d..a90df7dfa0f5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1293,6 +1293,7 @@
   ./services/web-apps/slskd.nix
   ./services/web-apps/snipe-it.nix
   ./services/web-apps/sogo.nix
+  ./services/web-apps/stash.nix
   ./services/web-apps/trilium.nix
   ./services/web-apps/tt-rss.nix
   ./services/web-apps/vikunja.nix
diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
new file mode 100644
index 000000000000..4b67f7626e8e
--- /dev/null
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -0,0 +1,95 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.stash;
+in
+{
+  options = {
+    services.stash = {
+      enable = mkEnableOption "An organizer for your porn, written in Go.";
+
+      package = mkPackageOption pkgs "stash" { };
+
+      dataDir = mkOption {
+        type = types.str;
+        default = "/var/lib/stash";
+        description = "The state directory where stash stores its metadata, cache and generated files.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "stash";
+        description = "User account under which stash runs.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "stash";
+        description = "Group under which stash runs.";
+      };
+
+      ip = mkOption {
+        type = types.str;
+        default = "0.0.0.0";
+        example = "::1";
+        description = "The ip that the server should bind to.";
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 9999;
+        description = "The port that the server should listen on.";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc "Open ports in the firewall for the stash web interface";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.stash = {
+      description = "Stash";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      environment = {
+        STASH_HOST = cfg.ip;
+        STASH_PORT = toString cfg.port;
+        STASH_GENERATED = "${cfg.dataDir}/generated";
+        STASH_METADATA = "${cfg.dataDir}/metadata";
+        STASH_CACHE = "${cfg.dataDir}/cache";
+      };
+      preStart = ''
+        touch ${cfg.dataDir}/config.yml
+      '';
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "on-failure";
+        WorkingDirectory = cfg.dataDir;
+        ExecStart = "${cfg.package}/bin/stash";
+      };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    users.users = mkIf (cfg.user == "stash") {
+      stash = {
+        group = cfg.group;
+        home = cfg.dataDir;
+        createHome = true;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "stash") {
+      stash = { };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c221835f9a6a..031e2c0af324 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -741,6 +741,7 @@ in {
   stalwart-mail = handleTest ./stalwart-mail.nix {};
   stargazer = runTest ./web-servers/stargazer.nix;
   starship = handleTest ./starship.nix {};
+  stash = handleTest ./stash.nix {};
   static-web-server = handleTest ./web-servers/static-web-server.nix {};
   step-ca = handleTestOn ["x86_64-linux"] ./step-ca.nix {};
   stratis = handleTest ./stratis {};
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
new file mode 100644
index 000000000000..16addce27fba
--- /dev/null
+++ b/nixos/tests/stash.nix
@@ -0,0 +1,23 @@
+import ./make-test-python.nix ({ lib, ... }:
+
+with lib;
+
+{
+  name = "stash";
+  meta.maintainers = with maintainers; [ halfdrie ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.stash = {
+        enable = true;
+        port = 1234;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("stash.service")
+    machine.wait_for_open_port(1234)
+    machine.succeed("curl --fail http://localhost:1234/")
+  '';
+})
diff --git a/pkgs/servers/stash/default.nix b/pkgs/servers/stash/default.nix
new file mode 100644
index 000000000000..1e2458e71120
--- /dev/null
+++ b/pkgs/servers/stash/default.nix
@@ -0,0 +1,110 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, mkYarnPackage
+, fetchYarnDeps
+, buildGoModule
+, darwin
+, makeWrapper
+, ffmpeg-full
+, vips
+}:
+
+let
+  version = "0.22.1";
+
+  # these hashes can be updated by update.sh
+  gitHash = "113f0b7d";
+  srcHash = "sha256-QtAZ9+ujqHm4lMGOf4tiBYio/LKAeBc6WPkfDH2mKOE=";
+  yarnHash = "sha256-qP/9EK7rZQ7Wn0WQmrWcJhiD73S5I6TnSfYE0fJqFsI=";
+
+  baseSrc = fetchFromGitHub {
+    owner = "stashapp";
+    repo = "stash";
+    rev = "v${version}";
+    hash = srcHash;
+  };
+
+  ui = mkYarnPackage rec {
+    inherit version;
+    pname = "stash-ui";
+    src = "${baseSrc}/ui/v2.5";
+
+    offlineCache = fetchYarnDeps {
+      yarnLock = "${src}/yarn.lock";
+      hash = yarnHash;
+    };
+
+    postPatch = ''
+      substituteInPlace codegen.yml --replace "../../graphql/" "${baseSrc}/graphql/"
+    '';
+
+    configurePhase = ''
+      ln -s $node_modules node_modules
+    '';
+
+    buildPhase = ''
+      export HOME=$(mktemp -d)
+      export VITE_APP_DATE="1970-01-01 00:00:00"
+      export VITE_APP_GITHASH=${gitHash}
+      export VITE_APP_STASH_VERSION=v${version}
+      export VITE_APP_NOLEGACY=true
+
+      yarn --offline run gqlgen
+      yarn --offline build
+    '';
+
+    installPhase = "mv build $out";
+
+    distPhase = "true";
+  };
+in
+buildGoModule rec {
+  inherit version;
+  pname = "stash";
+  src = baseSrc;
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X 'github.com/stashapp/stash/internal/build.buildstamp=1970-01-01 00:00:00'"
+    "-X 'github.com/stashapp/stash/internal/build.githash=${gitHash}'"
+    "-X 'github.com/stashapp/stash/internal/build.version=v${version}'"
+    "-X 'github.com/stashapp/stash/internal/build.officialBuild=true'"
+  ];
+  tags = [ "sqlite_stat4" ];
+
+  subPackages = [ "cmd/phasher" "cmd/stash" ];
+
+  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Cocoa WebKit ]);
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  preBuild = ''
+    cp -R ${ui} ui/v2.5/build
+
+    # `go mod tidy` requires internet access and does nothing
+    echo "skip_mod_tidy: true" >> gqlgen.yml
+
+    # unset `GOFLAGS` because `gqlgen` does not work with `-trimpath`
+    GOFLAGS="" go generate ./cmd/stash
+  '';
+
+  postFixup = ''
+    for bin in $out/bin/phasher $out/bin/stash; do
+      wrapProgram $bin --prefix PATH : "${lib.makeBinPath [ ffmpeg-full vips ]}"
+    done
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "An organizer for your porn, written in Go.";
+    homepage = "https://stashapp.cc/";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ halfdrie ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/servers/stash/update.sh b/pkgs/servers/stash/update.sh
new file mode 100755
index 000000000000..f432a879272d
--- /dev/null
+++ b/pkgs/servers/stash/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl prefetch-yarn-deps nix-prefetch-github
+
+set -euo pipefail
+pushd "$(dirname "${BASH_SOURCE[0]}")"
+
+latest=$(curl -s https://api.github.com/repos/stashapp/stash/tags | jq '.[0]')
+version="$(expr $(echo $latest | jq -r .name) : 'v\(.*\)')"
+gitHash="$(echo $latest | jq -r '.commit.sha' | cut -c1-8)"
+
+srcHash=$(nix-prefetch-github stashapp stash --rev v${version} | jq -r .hash)
+
+curl -s "https://raw.githubusercontent.com/stashapp/stash/v${version}/ui/v2.5/yarn.lock" --output yarn.lock
+yarnHash=$(prefetch-yarn-deps yarn.lock)
+yarnHash=$(nix hash to-sri --type sha256 "$yarnHash")
+rm -f yarn.lock
+
+echo "version = \"$version\";"
+echo "gitHash = \"$gitHash\";"
+echo "srcHash = \"$srcHash\";"
+echo "yarnHash = \"$yarnHash\";"
+
+sed -i -E -e "s#version = \".*\"#version = \"$version\"#" default.nix
+sed -i -E -e "s#gitHash = \".*\"#gitHash = \"$gitHash\"#" default.nix
+sed -i -E -e "s#srcHash = \".*\"#srcHash = \"$srcHash\"#" default.nix
+sed -i -E -e "s#yarnHash = \".*\"#yarnHash = \"$yarnHash\"#" default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2465258dea29..9d28c615af64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7756,6 +7756,8 @@ with pkgs;
 
   soupault = callPackage ../tools/typesetting/soupault { };
 
+  stash = callPackage ../servers/stash { };
+
   stratisd = callPackage ../tools/filesystems/stratisd { };
 
   stratis-cli = callPackage ../tools/filesystems/stratis-cli { };
