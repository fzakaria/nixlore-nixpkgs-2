From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nodejs: add missing darwin Libsystem
Date: Tue, 03 Aug 2021 12:09:34 +0000
Message-ID: <132543.patch.72c9b9d0786b@nixpkgs.nixlore.dev>
In-Reply-To: <132543@nixpkgs.nixlore.dev>
References: <132543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132543/commits/72c9b9d0786be1716a04650be1aa837b3b9075b8
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 55ef7bbf1893..27868f9cbb1f 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation {
     inherit sha256;
   };
 
-  buildInputs = optionals stdenv.isDarwin [ CoreServices ApplicationServices ]
+  buildInputs = optionals stdenv.isDarwin [ CoreServices ApplicationServices darwin.Libsystem ]
     ++ [ zlib libuv openssl http-parser icu ];
 
   nativeBuildInputs = [ which pkg-config python ]
