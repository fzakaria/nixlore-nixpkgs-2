From: "Thomas Dy" <thatsmydoing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redis: move pkgconfig to nativeBuildInputs
Date: Tue, 29 Dec 2020 03:23:54 +0000
Message-ID: <107860.patch.17f33c9be14a@nixpkgs.nixlore.dev>
In-Reply-To: <107860@nixpkgs.nixlore.dev>
References: <107860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107860/commits/17f33c9be14afa8a21fe0844cd5c3dd7b3a8d02c
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/redis/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/redis/default.nix b/pkgs/servers/nosql/redis/default.nix
index 5865c4f55b61..507416be7339 100644
--- a/pkgs/servers/nosql/redis/default.nix
+++ b/pkgs/servers/nosql/redis/default.nix
@@ -20,7 +20,9 @@ stdenv.mkDerivation rec {
     ''}
   '';
 
-  buildInputs = [ lua pkgconfig ]
+  nativeBuildInputs = [ pkgconfig ];
+
+  buildInputs = [ lua ]
     ++ stdenv.lib.optional (stdenv.isLinux && !stdenv.hostPlatform.isMusl) systemd
     ++ stdenv.lib.optionals tlsSupport [ openssl ];
   # More cross-compiling fixes.
