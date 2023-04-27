From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alephone: fix cross compilation by setting AR in makeFlags
Date: Thu, 27 Apr 2023 12:35:45 +0000
Message-ID: <228516.patch.e252ea9d0640@nixpkgs.nixlore.dev>
In-Reply-To: <228516@nixpkgs.nixlore.dev>
References: <228516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228516/commits/e252ea9d06402a215968c9e5b073d125ed6db072
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/alephone/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/alephone/default.nix b/pkgs/games/alephone/default.nix
index 98b21865d7ca..0a88c91e8a84 100644
--- a/pkgs/games/alephone/default.nix
+++ b/pkgs/games/alephone/default.nix
@@ -39,6 +39,7 @@ let
     ];
 
     configureFlags = [ "--with-boost=${boost}" ];
+    makeFlags = [ "AR:=$(AR)" ];
 
     enableParallelBuilding = true;
 
