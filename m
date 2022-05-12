From: "Eliza Velasquez" <4576666+elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mujmap: fix darwin build
Date: Thu, 12 May 2022 02:32:14 +0000
Message-ID: <172648.patch.c2814317bcdf@nixpkgs.nixlore.dev>
In-Reply-To: <172648@nixpkgs.nixlore.dev>
References: <172648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172648/commits/c2814317bcdf6004c3489123edee0dd3880e88a0
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mujmap/default.nix | 7 +++++--
 pkgs/top-level/all-packages.nix                 | 4 +++-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/mujmap/default.nix b/pkgs/applications/networking/mujmap/default.nix
index 0f7ad07e5132..1b888918f15a 100644
--- a/pkgs/applications/networking/mujmap/default.nix
+++ b/pkgs/applications/networking/mujmap/default.nix
@@ -2,6 +2,8 @@
 , fetchFromGitHub
 , rustPlatform
 , notmuch
+, stdenv
+, Security
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -17,8 +19,9 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-nrLorxdJdQvCG8WhfsvHtWizrkzD38XqgeNyksKbvN4=";
 
-  buildInputs = [ notmuch ];
-  propagatedUserEnvPkgs = [ notmuch ];
+  buildInputs = [
+    notmuch
+  ] ++ lib.optional stdenv.isDarwin Security;
 
   meta = with lib; {
     description = "Bridge for synchronizing email and tags between JMAP and notmuch";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 229336035999..331c42f098af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7782,7 +7782,9 @@ with pkgs;
 
   mtail = callPackage ../servers/monitoring/mtail { };
 
-  mujmap = callPackage ../applications/networking/mujmap {};
+  mujmap = callPackage ../applications/networking/mujmap {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   multitail = callPackage ../tools/misc/multitail { };
 
