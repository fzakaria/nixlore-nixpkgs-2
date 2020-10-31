From: "Aleksandr Krivoshchekov" <SuperPaintmanDeveloper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] 1password: add shell completion
Date: Sat, 31 Oct 2020 20:16:04 +0000
Message-ID: <102268.patch.ada3adcb9305@nixpkgs.nixlore.dev>
In-Reply-To: <102268@nixpkgs.nixlore.dev>
References: <102268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102268/commits/ada3adcb9305dd1bf46f4c3ecb483aa65460d23e
X-GitHub-Login: SuperPaintman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add shell completions for bash and zsh.
---
 pkgs/applications/misc/1password/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
index 34b9b21f57d5..627300b3152c 100644
--- a/pkgs/applications/misc/1password/default.nix
+++ b/pkgs/applications/misc/1password/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchzip, autoPatchelfHook, fetchurl, xar, cpio }:
+{ stdenv, fetchzip, autoPatchelfHook, fetchurl, xar, cpio, installShellFiles }:
 
 stdenv.mkDerivation rec {
   pname = "1password";
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
     };
 
   buildInputs = stdenv.lib.optionals stdenv.isDarwin [ xar cpio ];
+  
+  postPhases = [ "postInstall" ];
 
   unpackPhase = stdenv.lib.optionalString stdenv.isDarwin ''
     xar -xf $src
@@ -29,10 +31,15 @@ stdenv.mkDerivation rec {
   installPhase = ''
     install -D op $out/bin/op
   '';
+  
+  postInstall = ''
+    installShellCompletion --bash --name op <($out/bin/op completion bash)
+    installShellCompletion --zsh --name _op <($out/bin/op completion zsh)
+  '';
 
   dontStrip = stdenv.isDarwin;
 
-  nativeBuildInputs = stdenv.lib.optionals stdenv.isLinux [ autoPatchelfHook ];
+  nativeBuildInputs = [ installShellFiles ] ++ stdenv.lib.optionals stdenv.isLinux [ autoPatchelfHook ];
 
   doInstallCheck = true;
 
