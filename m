From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost: split into mattermost-server and mattermost-webapp
Date: Mon, 18 Oct 2021 20:54:46 +0000
Message-ID: <142140.patch.4ecb5f08baae@nixpkgs.nixlore.dev>
In-Reply-To: <142140@nixpkgs.nixlore.dev>
References: <142140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142140/commits/4ecb5f08baae6332878501ee74c483b732f2db98
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This improves overriding and build debug and paves the way for
attempting to build mattermost-webapp from source.
---
 pkgs/servers/mattermost/default.nix        | 70 ++++------------------
 pkgs/servers/mattermost/server/default.nix | 28 +++++++++
 pkgs/servers/mattermost/webapp/default.nix | 30 ++++++++++
 pkgs/top-level/all-packages.nix            |  3 +
 4 files changed, 74 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/servers/mattermost/server/default.nix
 create mode 100644 pkgs/servers/mattermost/webapp/default.nix

diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
index 4bf4a41234c8..dcf9a03b6e37 100644
--- a/pkgs/servers/mattermost/default.nix
+++ b/pkgs/servers/mattermost/default.nix
@@ -1,58 +1,14 @@
-{ lib, stdenv, fetchurl, fetchFromGitHub, buildGoModule, buildEnv }:
-
-let
-  version = "5.37.2";
-
-  mattermost-server = buildGoModule rec {
-    pname = "mattermost-server";
-    inherit version;
-
-    src = fetchFromGitHub {
-      owner = "mattermost";
-      repo = pname;
-      rev = "v${version}";
-      sha256 = "sha256-kO5wSj/ApPhS2k9a9VjS3Qk55azNZeiFmevAxSkdGe0=";
-    };
-
-    vendorSha256 = null;
-    doCheck = false;
-
-    ldflags = [
-      "-s" "-w" "-X github.com/mattermost/mattermost-server/v${lib.versions.major version}/model.BuildNumber=${version}"
-    ];
-
+{ lib, mattermost-server, mattermost-webapp, buildEnv }:
+
+buildEnv {
+  name = "mattermost-${mattermost-server.version}";
+  paths = [ mattermost-server mattermost-webapp ];
+
+  meta = with lib; {
+    description = "Open-source, self-hosted Slack-alternative";
+    homepage = "https://www.mattermost.org";
+    license = with licenses; [ agpl3 asl20 ];
+    maintainers = with maintainers; [ fpletz ryantm ];
+    platforms = platforms.unix;
   };
-
-  mattermost-webapp = stdenv.mkDerivation {
-    pname = "mattermost-webapp";
-    inherit version;
-
-    src = fetchurl {
-      url = "https://releases.mattermost.com/${version}/mattermost-${version}-linux-amd64.tar.gz";
-      sha256 = "sha256-BzQVkOPo/f6O2ncQ0taS3cZkglOL+D+zBcfNYrpMgTM=";
-    };
-
-    installPhase = ''
-      mkdir -p $out
-      tar --strip 1 --directory $out -xf $src \
-        mattermost/client \
-        mattermost/i18n \
-        mattermost/fonts \
-        mattermost/templates \
-        mattermost/config
-    '';
-  };
-
-in
-  buildEnv {
-    name = "mattermost-${version}";
-    paths = [ mattermost-server mattermost-webapp ];
-
-    meta = with lib; {
-      description = "Open-source, self-hosted Slack-alternative";
-      homepage = "https://www.mattermost.org";
-      license = with licenses; [ agpl3 asl20 ];
-      maintainers = with maintainers; [ fpletz ryantm ];
-      platforms = platforms.unix;
-    };
-  }
+}
diff --git a/pkgs/servers/mattermost/server/default.nix b/pkgs/servers/mattermost/server/default.nix
new file mode 100644
index 000000000000..017aecc0133b
--- /dev/null
+++ b/pkgs/servers/mattermost/server/default.nix
@@ -0,0 +1,28 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "mattermost-server";
+  version = "5.37.2";
+
+  src = fetchFromGitHub {
+    owner = "mattermost";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-kO5wSj/ApPhS2k9a9VjS3Qk55azNZeiFmevAxSkdGe0=";
+  };
+
+  vendorSha256 = null;
+  doCheck = false;
+
+  ldflags = [
+    "-s" "-w" "-X github.com/mattermost/mattermost-server/v${lib.versions.major version}/model.BuildNumber=${version}"
+  ];
+
+  meta = with lib; {
+    description = "Open-source, self-hosted Slack-alternative";
+    homepage = "https://www.mattermost.org";
+    license = with licenses; [ agpl3 asl20 ];
+    maintainers = with maintainers; [ fpletz ryantm ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/mattermost/webapp/default.nix b/pkgs/servers/mattermost/webapp/default.nix
new file mode 100644
index 000000000000..5422c3bec262
--- /dev/null
+++ b/pkgs/servers/mattermost/webapp/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "mattermost-webapp";
+  version = "5.37.2";
+
+  src = fetchurl {
+    url = "https://releases.mattermost.com/${version}/mattermost-${version}-linux-amd64.tar.gz";
+    sha256 = "sha256-BzQVkOPo/f6O2ncQ0taS3cZkglOL+D+zBcfNYrpMgTM=";
+  };
+
+  installPhase = ''
+    mkdir -p $out
+    tar --strip 1 --directory $out -xf $src \
+    mattermost/client \
+    mattermost/i18n \
+    mattermost/fonts \
+    mattermost/templates \
+    mattermost/config
+  '';
+
+  meta = with lib; {
+    description = "Open-source, self-hosted Slack-alternative";
+    homepage = "https://www.mattermost.org";
+    license = with licenses; [ agpl3 asl20 ];
+    maintainers = with maintainers; [ fpletz ryantm ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74350e7bc84e..3f1ebcf7b189 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20586,6 +20586,9 @@ with pkgs;
   };
 
   mattermost = callPackage ../servers/mattermost { };
+  mattermost-server = callPackage ../servers/mattermost/server { };
+  mattermost-webapp = callPackage ../servers/mattermost/webapp { };
+
   matterircd = callPackage ../servers/mattermost/matterircd.nix { };
   matterbridge = callPackage ../servers/matterbridge { };
 
