From: "dantefromhell" <90508808+dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Version bump 2.2.7 -> 2.3.2
Date: Mon, 29 Nov 2021 22:42:26 +0000
Message-ID: <147948.patch.825c34778b94@nixpkgs.nixlore.dev>
In-Reply-To: <147948@nixpkgs.nixlore.dev>
References: <147948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147948/commits/825c34778b9475a1eff684c3753007334eaba078
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional changes
- Added edk2 dependency introduced in [commit aeb2a64](https://github.com/quickemu-project/quickemu/commit/aeb2a64720fd3bfdbb0553a3b3b1249c462b06d9)
- Github repo owner was renamed from "wimpysworld" to "quickemu-project"
---
 pkgs/development/quickemu/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
index f7807a9d1c9a..d243848437b3 100644
--- a/pkgs/development/quickemu/default.nix
+++ b/pkgs/development/quickemu/default.nix
@@ -20,6 +20,7 @@
 }:
 let
   runtimePaths = [
+    edk2
     qemu
     gnugrep
     jq
@@ -40,13 +41,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "quickemu";
-  version = "2.2.7";
+  version = "2.3.2";
 
   src = fetchFromGitHub {
-    owner = "wimpysworld";
+    owner = "quickemu-project";
     repo = pname;
     rev = version;
-    sha256 = "sha256-TNG1pCePsi12QQafhayhj+V5EXq+v7qmaW5v5X8ER6s=";
+    sha256 = "sha256-15cilf7ccj88c9f4qw1b5mjzgi2f3c854b4xlz1k22xdlx8zwd3f";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -65,7 +66,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Quickly create and run optimised Windows, macOS and Linux desktop virtual machines";
-    homepage = "https://github.com/wimpysworld/quickemu";
+    homepage = "https://github.com/quickemu-project/quickemu";
     license = licenses.mit;
     maintainers = with maintainers; [ fedx-sudo ];
   };
