From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lima: wrapper improvements
Date: Wed, 29 Jun 2022 06:15:28 +0000
Message-ID: <179521.patch.44dab3272d74@nixpkgs.nixlore.dev>
In-Reply-To: <179521@nixpkgs.nixlore.dev>
References: <179521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179521/commits/44dab3272d742e186b01f85334c2fab2076f0813
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/lima/wrapper.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/lima/wrapper.nix b/pkgs/applications/virtualization/lima/wrapper.nix
index 16608157fa1e..5c85e7a08b7b 100644
--- a/pkgs/applications/virtualization/lima/wrapper.nix
+++ b/pkgs/applications/virtualization/lima/wrapper.nix
@@ -1,5 +1,5 @@
 { lib
-, runCommand
+, runCommandLocal
 , makeWrapper
 , lima-unwrapped
 , qemu
@@ -17,14 +17,12 @@ let
   );
 
 in
-runCommand lima.name
+runCommandLocal lima.name
 {
   name = "${lima.pname}-wrapper-${lima.version}";
 
   inherit (lima) pname version passthru;
 
-  preferLocalBuild = true;
-
   meta = builtins.removeAttrs lima.meta [ "outputsToInstall" ];
 
   nativeBuildInputs = [ makeWrapper ];
@@ -33,5 +31,5 @@ runCommand lima.name
     mkdir -p $out/bin
     ln -s ${lima-unwrapped}/share $out/share
     makeWrapper ${lima-unwrapped}/bin/limactl $out/bin/limactl \
-      --prefix PATH : ${binPath}
+      --prefix PATH : ${lib.escapeShellArg binPath}
   ''
