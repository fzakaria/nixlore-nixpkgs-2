From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv/check-meta: description may not end in period
Date: Fri, 14 May 2021 18:12:36 +0000
Message-ID: <123015.patch.4bb3645421c1@nixpkgs.nixlore.dev>
In-Reply-To: <123015@nixpkgs.nixlore.dev>
References: <123015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123015/commits/4bb3645421c1c6138dcf2b92a6211538ee84b480
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index ac62ad30829a..be890d0168d7 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -202,7 +202,7 @@ let
 
   metaTypes = with lib.types; rec {
     # These keys are documented
-    description = str;
+    description = strMatching "|.*[^.]"; # empty or not ending in a period
     mainProgram = str;
     longDescription = str;
     branch = str;
