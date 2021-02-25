From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP
Date: Thu, 25 Feb 2021 19:46:13 +0000
Message-ID: <114402.patch.741e41ce898c@nixpkgs.nixlore.dev>
In-Reply-To: <114402@nixpkgs.nixlore.dev>
References: <114402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114402/commits/741e41ce898c0074d0e2482844768fe5a0c8aec7
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../urfave-cli-completion/default.nix         | 40 ++++++++++++
 .../libraries/urfave-cli-completion/v1.nix    | 28 +++++++++
 .../libraries/urfave-cli-completion/v2.nix    | 28 +++++++++
 pkgs/development/tools/infracost/default.nix  | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 +++
 5 files changed, 166 insertions(+)
 create mode 100644 pkgs/development/libraries/urfave-cli-completion/default.nix
 create mode 100644 pkgs/development/libraries/urfave-cli-completion/v1.nix
 create mode 100644 pkgs/development/libraries/urfave-cli-completion/v2.nix
 create mode 100644 pkgs/development/tools/infracost/default.nix

diff --git a/pkgs/development/libraries/urfave-cli-completion/default.nix b/pkgs/development/libraries/urfave-cli-completion/default.nix
new file mode 100644
index 000000000000..288ee9dbbb9e
--- /dev/null
+++ b/pkgs/development/libraries/urfave-cli-completion/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchFromGitHub, writeShellScript, urfave-cli-completion_1, urfave-cli-completion_2 }:
+
+stdenv.mkDerivation rec {
+  pname = "urfave-cli-completion";
+  version = "2.3.0";
+
+  srcs = [
+    urfave-cli-completion_1
+    urfave-cli-completion_2
+  ];
+
+  dontUnpack = true;
+  installPhase = let
+    linkCompletionsScript = writeShellScript "linkCompletions" ''
+      VER="$1"; NAME="$2"; OUT="$3"
+      DIR="$( cd "$( dirname "''${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
+      mkdir -p $OUT/share/bash-completion/completions $OUT/share/zsh/site-functions
+      # Our typical $NAME.bash format wouldn't work with the script
+      ln -s "$DIR/$VER/bash_autocomplete" \
+            "$out/share/bash-completion/completions/$NAME"
+      ln -s "$DIR/$VER/zsh_autocomplete" \
+            "$out/share/zsh/site-functions/_$NAME"
+    '';
+  in
+  ''
+    runHook preInstallCheck
+    mkdir -p $out/share/urfave-cli-complete
+    ln -s ${urfave-cli-completion_2}/share/urfave-cli-complete/v2 $out/share/urfave-cli-complete
+    ln -s ${urfave-cli-completion_1}/share/urfave-cli-complete/v1 $out/share/urfave-cli-complete
+    install -D ${linkCompletionsScript} $out/share/urfave-cli-complete/linkCompletions
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/urfave/cli/";
+    description = "Auto-completion files for urfave/cli powered tools";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jk ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/urfave-cli-completion/v1.nix b/pkgs/development/libraries/urfave-cli-completion/v1.nix
new file mode 100644
index 000000000000..2ae3b0614160
--- /dev/null
+++ b/pkgs/development/libraries/urfave-cli-completion/v1.nix
@@ -0,0 +1,28 @@
+{ lib, fetchFromGitHub }:
+
+let
+  pname = "urfave-cli-completion";
+  version = "1.22.5";
+in fetchFromGitHub {
+  name = "${pname}-${version}";
+  owner = "urfave";
+  repo = "cli";
+  rev = "v${version}";
+  sha256 = "sha256-ZR3f7aFl0F9pZp/Bz2jpxhVrpkn2VnF6alg2Zc7B46o=";
+
+  postFetch = ''
+    tar xf $downloadedFile --strip=1
+    # remove shebang
+    sed -i '1,2d' autocomplete/bash_autocomplete
+    install -D -m 444 autocomplete/* -t $out/share/urfave-cli-complete/v1
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/urfave/cli/";
+    description = "Auto-completion files for urfave/cli powered tools";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jk ];
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/development/libraries/urfave-cli-completion/v2.nix b/pkgs/development/libraries/urfave-cli-completion/v2.nix
new file mode 100644
index 000000000000..42a95393d28e
--- /dev/null
+++ b/pkgs/development/libraries/urfave-cli-completion/v2.nix
@@ -0,0 +1,28 @@
+{ lib, fetchFromGitHub }:
+
+let
+  pname = "urfave-cli-completion";
+  version = "2.3.0";
+in fetchFromGitHub {
+  name = "${pname}-${version}";
+  owner = "urfave";
+  repo = "cli";
+  rev = "v${version}";
+  sha256 = "sha256-pum0HXz4bnh7x7U2KofgMoYGggSvQtB65798MNOUJcE=";
+
+  postFetch = ''
+    tar xf $downloadedFile --strip=1
+    # remove shebang
+    sed -i '1,2d' autocomplete/bash_autocomplete
+    install -D -m 444 autocomplete/* -t $out/share/urfave-cli-complete/v2
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/urfave/cli/";
+    description = "Auto-completion files for urfave/cli powered tools";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jk ];
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/development/tools/infracost/default.nix b/pkgs/development/tools/infracost/default.nix
new file mode 100644
index 000000000000..d690af87a919
--- /dev/null
+++ b/pkgs/development/tools/infracost/default.nix
@@ -0,0 +1,62 @@
+{ lib, buildGoModule, fetchFromGitHub, urfave-cli-completion }:
+
+buildGoModule rec {
+  pname = "infracost";
+  version = "0.7.20";
+
+  src = fetchFromGitHub {
+    owner = "infracost";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-3r9OdVhrZtWm/yhgvlUXcdrq2/lIJ3cuYgB/tvuaFcU=";
+  };
+
+  vendorSha256 = "sha256-wdO+cv4EOLJir4dqG9Rvis7vIr68bKPHupWESc9hNtg=";
+
+  preBuild = ''
+    buildFlagsArray+=("-ldflags" "-s -w -X github.com/infracost/infracost/internal/version.Version=v${version}")
+  '';
+
+  # runs terraform init which attempts to create files
+  doCheck = false;
+
+  # postInstall = ''
+  #   mkdir -p $out/share/bash-completion/completions $out/share/zsh/site-functions
+  #   ln -s ${urfave-cli-completion}/share/urfave-cli-complete/v2/bash_autocomplete \
+  #         $out/share/bash-completion/completions/infracost
+  #   ln -s ${urfave-cli-completion}/share/urfave-cli-complete/v2/zsh_autocomplete \
+  #         $out/share/zsh/site-functions/_infracost
+  # '';
+  postInstall = ''
+    ${urfave-cli-completion}/share/urfave-cli-complete/linkCompletions "v2" "infracost" "$out"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    # Add statefile to avoid remote update checks
+    export HOME="$TMPDIR"
+    INFRACOST_DIR="$HOME/.config/infracost"
+    mkdir -p "$INFRACOST_DIR"
+    echo '{
+      "installId": "00000000-0000-0000-0000-000000000000",
+      "latestReleaseVersion": "v${version}",
+      "latestReleaseCheckedAt": "1970-01-01T00:00:00Z"
+    }' > "$INFRACOST_DIR/.state.json"
+
+    $out/bin/infracost --help
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    homepage = "https://infracost.io/";
+    changelog = "https://github.com/infracost/infracost/releases/tag/v${version}/";
+    description = "Cloud cost estimates for Terraform in your CLI and pull requests";
+    longDescription = ''
+      Infracost shows hourly and monthly cost estimates for a Terraform project.
+      This helps developers, DevOps et al. quickly see the cost breakdown and compare different deployment options upfront.
+    '';
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0ee71096e03..fc4eb243b194 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2495,6 +2495,8 @@ in
 
   ifm = callPackage ../tools/graphics/ifm {};
 
+  infracost = callPackage ../development/tools/infracost { };
+
   ink = callPackage ../tools/misc/ink { };
 
   interlock = callPackage ../servers/interlock {};
@@ -8636,6 +8638,12 @@ in
 
   urdfdom-headers = callPackage ../development/libraries/urdfdom-headers {};
 
+  urfave-cli-completion_2 = callPackage ../development/libraries/urfave-cli-completion/v2.nix {};
+  urfave-cli-completion_1 = callPackage ../development/libraries/urfave-cli-completion/v1.nix {};
+
+  # urfave-cli-completion = urfave-cli-completion_2;
+  urfave-cli-completion = callPackage ../development/libraries/urfave-cli-completion {};
+
   uriparser = callPackage ../development/libraries/uriparser {};
 
   urlscan = callPackage ../applications/misc/urlscan { };
