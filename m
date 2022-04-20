From: "Aleksei Sidorov" <sauron1987@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sccache: Fix sccache compilation on aarch64-linux platform
Date: Wed, 20 Apr 2022 17:04:17 +0000
Message-ID: <169460.patch.e551794bfe83@nixpkgs.nixlore.dev>
In-Reply-To: <169460@nixpkgs.nixlore.dev>
References: <169460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169460/commits/e551794bfe83c9140bfb94e6ac843e58a7b77718
X-GitHub-Login: alekseysidorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sccache-dist is only supported on x86_64 Linux machines, see this
comment:

https://github.com/mozilla/sccache/blob/main/src/bin/sccache-dist/main.rs#L69
---
 pkgs/development/tools/misc/sccache/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/sccache/default.nix b/pkgs/development/tools/misc/sccache/default.nix
index d2833ce9da62..a8f7f63d0222 100644
--- a/pkgs/development/tools/misc/sccache/default.nix
+++ b/pkgs/development/tools/misc/sccache/default.nix
@@ -16,7 +16,8 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin Security;
 
-  buildFeatures = lib.optionals (!stdenv.isDarwin) [ "dist-client" "dist-server" ];
+  # sccache-dist is only supported on x86_64 Linux machines.
+  buildFeatures = lib.optionals (stdenv.system == "x86_64-linux") [ "dist-client" "dist-server" ];
 
   # Tests fail because of client server setup which is not possible inside the pure environment,
   # see https://github.com/mozilla/sccache/issues/460
