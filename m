From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pmbootstrap: Fix annotation for brokenness.
Date: Fri, 19 Nov 2021 03:15:08 +0000
Message-ID: <146576.patch.4e0d07e85093@nixpkgs.nixlore.dev>
In-Reply-To: <146576@nixpkgs.nixlore.dev>
References: <146576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146576/commits/4e0d07e85093984e6fd7b46c610a852a5ed0f417
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Late-night typo caused it to do nothing.
---
 pkgs/tools/misc/pmbootstrap/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/pmbootstrap/default.nix b/pkgs/tools/misc/pmbootstrap/default.nix
index dfebfbddd507..f3cacf32cf1e 100644
--- a/pkgs/tools/misc/pmbootstrap/default.nix
+++ b/pkgs/tools/misc/pmbootstrap/default.nix
@@ -87,13 +87,12 @@ buildPythonApplication rec {
 
   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ git openssl ]}" ];
 
-  # https://github.com/NixOS/nixpkgs/pull/146576#issuecomment-974267651
-  broken = stdenv.isDarwin && stdenv.isAarch64;
-
   meta = with lib; {
     description = "Sophisticated chroot/build/flash tool to develop and install postmarketOS";
     homepage = "https://gitlab.com/postmarketOS/pmbootstrap";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ payas ];
+    # https://github.com/NixOS/nixpkgs/pull/146576#issuecomment-974267651
+    broken = stdenv.isDarwin && stdenv.isAarch64;
   };
 }
