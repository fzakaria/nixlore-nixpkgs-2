From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] trealla: mark as broken on Apple Intel
Date: Mon, 10 Jul 2023 16:41:49 +0000
Message-ID: <242673.patch.0a8d3956fc28@nixpkgs.nixlore.dev>
In-Reply-To: <242673@nixpkgs.nixlore.dev>
References: <242673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242673/commits/0a8d3956fc289161538d253eb822a10a063f857a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/trealla/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/trealla/default.nix b/pkgs/development/interpreters/trealla/default.nix
index b33d2595d8a1..1c47005f7207 100644
--- a/pkgs/development/interpreters/trealla/default.nix
+++ b/pkgs/development/interpreters/trealla/default.nix
@@ -86,5 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ siraben AndersonTorres ];
     mainProgram = "tpl";
     platforms = lib.platforms.all;
+    broken = stdenv.isDarwin && stdenv.isx86_64;
   };
 })
