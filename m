From: "Leo Gaskin" <leo.gaskin@le0.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] netdata: Ensure that netdata-claim.sh can find netdatacli
Date: Fri, 18 Jun 2021 17:22:37 +0000
Message-ID: <127381.patch.7f70f7ff2c9f@nixpkgs.nixlore.dev>
In-Reply-To: <127381@nixpkgs.nixlore.dev>
References: <127381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127381/commits/7f70f7ff2c9fed7822ce2c8377b8eb28bbb9b60c
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index e1694989c4a7..75eef09f3ba1 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -79,7 +79,6 @@ in stdenv.mkDerivation rec {
   ];
 
   postFixup = ''
-    rm -r $out/sbin
     wrapProgram $out/bin/netdata-claim.sh --prefix PATH : ${openssl}/bin
   '';
 
