From: "Aleksandr Krivoshchekov" <SuperPaintmanDeveloper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] 1password: fix formatting
Date: Sat, 31 Oct 2020 20:16:05 +0000
Message-ID: <102268.patch.19caa21c4895@nixpkgs.nixlore.dev>
In-Reply-To: <102268@nixpkgs.nixlore.dev>
References: <102268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102268/commits/19caa21c48959959e253897ba202966bc22fb235
X-GitHub-Login: SuperPaintman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/1password/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
index 627300b3152c..3bab57a23d89 100644
--- a/pkgs/applications/misc/1password/default.nix
+++ b/pkgs/applications/misc/1password/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     };
 
   buildInputs = stdenv.lib.optionals stdenv.isDarwin [ xar cpio ];
-  
+
   postPhases = [ "postInstall" ];
 
   unpackPhase = stdenv.lib.optionalString stdenv.isDarwin ''
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     install -D op $out/bin/op
   '';
-  
+
   postInstall = ''
     installShellCompletion --bash --name op <($out/bin/op completion bash)
     installShellCompletion --zsh --name _op <($out/bin/op completion zsh)
