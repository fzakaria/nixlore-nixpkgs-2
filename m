From: "Mon Aaraj" <mon.aaraj815@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tessen: refactor manpage installation
Date: Wed, 31 Aug 2022 18:16:27 +0000
Message-ID: <189153.patch.1473c495da29@nixpkgs.nixlore.dev>
In-Reply-To: <189153@nixpkgs.nixlore.dev>
References: <189153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189153/commits/1473c495da292104b3c2316095f8057703b81b9e
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tessen/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/tessen/default.nix b/pkgs/tools/security/tessen/default.nix
index 3e3a165c05bf..2374654da3ec 100644
--- a/pkgs/tools/security/tessen/default.nix
+++ b/pkgs/tools/security/tessen/default.nix
@@ -7,6 +7,7 @@
 , wl-clipboard
 , pass
 , bemenu
+, scdoc
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -20,7 +21,7 @@ stdenvNoCC.mkDerivation rec {
     sha256  = "sha256-U6obXpYzIprOJ+b3QiE+eDOq1s0DYiwM55qTga9/8TE=";
   };
 
-  nativeBuildInputs = [ makeWrapper installShellFiles ];
+  nativeBuildInputs = [ makeWrapper installShellFiles scdoc ];
 
   dontBuild = true;
 
@@ -32,7 +33,9 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   postInstall = ''
-    installManPage man/*
+    scdoc < man/tessen.1.scd > man/tessen.1
+    scdoc < man/tessen.5.scd > man/tessen.5
+    installManPage man/*.{1,5}
     installShellCompletion --cmd tessen \
       --bash completion/tessen.bash-completion \
       --fish completion/tessen.fish-completion
