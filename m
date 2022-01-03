From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/42] cmigemo: fix src usage
Date: Mon, 03 Jan 2022 20:16:38 +0000
Message-ID: <153386.patch.ff524021aaa4@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/ff524021aaa465d2e07999b5313241f7ce7d73de
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/cmigemo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/cmigemo/default.nix b/pkgs/tools/text/cmigemo/default.nix
index 77f0fdca640a..af3964a3f36c 100644
--- a/pkgs/tools/text/cmigemo/default.nix
+++ b/pkgs/tools/text/cmigemo/default.nix
@@ -6,7 +6,7 @@
 let
   iconvBin = if stdenv.isDarwin then libiconv else  buildPackages.stdenv.cc.libc;
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "cmigemo";
   version = "1.3e";
 
