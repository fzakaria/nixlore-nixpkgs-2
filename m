From: "Sinkerine" <git@15cm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Only add necessary files to $out/share/zplug. Also add the zplug man pages
Date: Wed, 26 Apr 2023 07:41:49 +0000
Message-ID: <228284.patch.395a7ede9d91@nixpkgs.nixlore.dev>
In-Reply-To: <228284@nixpkgs.nixlore.dev>
References: <228284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228284/commits/395a7ede9d910967b9f6e03fc77c0f8660a9a05a
X-GitHub-Login: sinkerine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LICENSE file is not in the 2.4.2 tag and there's not a release after that. I
would skip adding the license $out/licenses/zplug in this commit.

Reference: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=zplug
---
 pkgs/shells/zsh/zplug/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh/zplug/default.nix b/pkgs/shells/zsh/zplug/default.nix
index 035595c273b1..7fdc682387d7 100644
--- a/pkgs/shells/zsh/zplug/default.nix
+++ b/pkgs/shells/zsh/zplug/default.nix
@@ -18,7 +18,9 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/share/zplug
-    cp -r $src/* $out/share/zplug/
+    cp -r $src/{autoload,base,bin,init.zsh,misc} $out/share/zplug/
+    mkdir -p $out/share/man
+    cp -r $src/doc/man/* $out/share/man/
   '';
 
   meta = with lib; {
