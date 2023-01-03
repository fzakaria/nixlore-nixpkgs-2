From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nmh: add -Wno-stringop-truncation
Date: Tue, 03 Jan 2023 06:02:32 +0000
Message-ID: <208848.patch.26ecc0c359f6@nixpkgs.nixlore.dev>
In-Reply-To: <208848@nixpkgs.nixlore.dev>
References: <208848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208848/commits/26ecc0c359f627cdf7b3a0e8b13f4b2b5902c53a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/nmh/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/nmh/default.nix b/pkgs/tools/networking/nmh/default.nix
index 23c3efbbf313..e32da2708a5b 100644
--- a/pkgs/tools/networking/nmh/default.nix
+++ b/pkgs/tools/networking/nmh/default.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     readline
   ];
 
+  NIX_CFLAGS_COMPILE = "-Wno-stringop-truncation";
   doCheck = true;
   enableParallelBuilding = true;
 
