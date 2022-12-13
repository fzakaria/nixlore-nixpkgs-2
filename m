From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pueue: 2.1.0 -> 3.0.0
Date: Tue, 13 Dec 2022 21:23:07 +0000
Message-ID: <205973.patch.c616b3901533@nixpkgs.nixlore.dev>
In-Reply-To: <205973@nixpkgs.nixlore.dev>
References: <205973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205973/commits/c616b39015337e8aa46a8eb856ec89f0ebcd25fe
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pueue/default.nix | 25 ++++++++++++++----------
 pkgs/top-level/all-packages.nix          |  5 +++--
 2 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/pueue/default.nix b/pkgs/applications/misc/pueue/default.nix
index 27f4afb435f8..1adadc5d765b 100644
--- a/pkgs/applications/misc/pueue/default.nix
+++ b/pkgs/applications/misc/pueue/default.nix
@@ -1,36 +1,41 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, Libsystem
 , SystemConfiguration
 , installShellFiles
-, libiconv
 , rustPlatform
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "pueue";
-  version = "2.1.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "Nukesor";
     repo = "pueue";
     rev = "v${version}";
-    hash = "sha256-xUTkjj/PdlgDEp2VMwBuRtF/9iGGiN4FZizdOdcbTag=";
+    hash = "sha256-hKdGFfsCU8PHVNjEKF1UTccV3faGrmEvNtZVYg7VH/A=";
   };
 
-  cargoSha256 = "sha256-7VdPu+9RYoj4Xfb3J6GLOji7Fqxkk+Fswi4C4q33+jk=";
+  cargoHash = "sha256-xoyGhVhfk1SQJKjxgxQSbWD2oUY57A3D841Nci+GjMY=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+  ] ++ lib.optionals stdenv.isDarwin [
+    # used by libproc-rs, which pueue only uses on darwin
+    rustPlatform.bindgenHook
+  ];
 
   buildInputs = lib.optionals stdenv.isDarwin [
+    Libsystem
     SystemConfiguration
-    libiconv
   ];
 
-  checkFlags = [
-    "--test client_tests"
-    "--skip=test_single_huge_payload"
-    "--skip=test_create_unix_socket"
+  useNextest = true;
+
+  cargoTestFlags = [
+    "--workspace"
   ];
 
   postInstall = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f210979796a..2c1087020946 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5235,8 +5235,9 @@ with pkgs;
 
   proxmox-backup-client = callPackage ../applications/backup/proxmox-backup-client { };
 
-  pueue = callPackage ../applications/misc/pueue {
-    inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
+  pueue = darwin.apple_sdk_11_0.callPackage ../applications/misc/pueue {
+    inherit (darwin.apple_sdk_11_0.frameworks) SystemConfiguration;
+    inherit (darwin.apple_sdk_11_0) Libsystem;
   };
 
   pixcat = with python3Packages; toPythonApplication pixcat;
