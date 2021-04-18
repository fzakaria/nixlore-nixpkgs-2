From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mbedtls: add comment clarifying `no auto update`
Date: Sun, 18 Apr 2021 23:58:46 +0000
Message-ID: <119838.patch.ffe009394a85@nixpkgs.nixlore.dev>
In-Reply-To: <119838@nixpkgs.nixlore.dev>
References: <119838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119838/commits/ffe009394a8537c18daffebde3d6ff282b4d196a
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mbedtls/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/mbedtls/default.nix b/pkgs/development/libraries/mbedtls/default.nix
index 90baec04e225..057e86945298 100644
--- a/pkgs/development/libraries/mbedtls/default.nix
+++ b/pkgs/development/libraries/mbedtls/default.nix
@@ -11,6 +11,10 @@
 
 stdenv.mkDerivation rec {
   pname = "mbedtls";
+  # Auto updates are disabled due to repology listing dev releases as release
+  # versions. See
+  #  * https://github.com/NixOS/nixpkgs/pull/119838#issuecomment-822100428
+  #  * https://github.com/NixOS/nixpkgs/commit/0ee02a9d42b5fe1825b0f7cee7a9986bb4ba975d
   version = "2.26.0"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
