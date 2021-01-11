From: "Tim Otten" <totten@civicrm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mysql80: Fix additional libtool reference in 8.0.22
Date: Mon, 11 Jan 2021 08:09:36 +0000
Message-ID: <109006.patch.0f387ba18413@nixpkgs.nixlore.dev>
In-Reply-To: <109006@nixpkgs.nixlore.dev>
References: <109006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109006/commits/0f387ba1841386c3a503bc1ddeb40658d7d907d5
X-GitHub-Login: totten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mysql/8.0.x.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
index a11f5fe1465b..519ef64bca80 100644
--- a/pkgs/servers/sql/mysql/8.0.x.nix
+++ b/pkgs/servers/sql/mysql/8.0.x.nix
@@ -19,8 +19,10 @@ self = stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ bison cmake pkgconfig rpcsvc-proto ];
 
+  ## NOTE: MySQL upstream frequently twiddles the invocations of libtool. When updating, you might proactively grep for libtool references.
   postPatch = ''
-    substituteInPlace cmake/libutils.cmake --replace /usr/bin/ ""
+    substituteInPlace cmake/libutils.cmake --replace /usr/bin/libtool libtool
+    substituteInPlace cmake/os/Darwin.cmake --replace /usr/bin/libtool libtool
   '';
 
   buildInputs = [
