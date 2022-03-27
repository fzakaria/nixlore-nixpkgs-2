From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "gmailctl: 0.10.0 -> unstable-2022-03-24"
Date: Sun, 27 Mar 2022 16:05:02 +0000
Message-ID: <165965.patch.dc76d25685e5@nixpkgs.nixlore.dev>
In-Reply-To: <165965@nixpkgs.nixlore.dev>
References: <165965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165965/commits/dc76d25685e5ca246be45935c65c2290003956b4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit de5a0ee6fc3899d8dfd120e7659a7b74a728acec.
---
 pkgs/applications/networking/gmailctl/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/gmailctl/default.nix b/pkgs/applications/networking/gmailctl/default.nix
index 579b945ee37e..f024de8d55ed 100644
--- a/pkgs/applications/networking/gmailctl/default.nix
+++ b/pkgs/applications/networking/gmailctl/default.nix
@@ -6,17 +6,15 @@
 
 buildGoModule rec {
   pname = "gmailctl";
-  version = "unstable-2022-03-24";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "mbrt";
     repo = "gmailctl";
-    rev = "484bb689866987580e0576165180ef06375a543f";
-    sha256 = "sha256-hIoS64QEDJ1qq3KJ2H8HjgQl8SxuIo+xz7Ot8CdjjQA=";
+    rev = "v${version}";
+    sha256 = "sha256-JuE8+OW+qM6tir4A25tN2GTXQIkcKVE4uKbZNSTcNlA=";
   };
 
-  vendorSha256 = "sha256-KWM20a38jZ3/a45313kxY2LaCQyiNMEdfdIV78phrBo=";
-
   nativeBuildInputs = [
     installShellFiles
   ];
@@ -28,6 +26,8 @@ buildGoModule rec {
       --zsh <($out/bin/gmailctl completion zsh)
   '';
 
+  vendorSha256 = "sha256-nAczO439tRiQU9f9LbJVENJiURVRnBAInwUp699RxOY=";
+
   doCheck = false;
 
   meta = with lib; {
