From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] howard-hinnant-date: fix pkg-config variable substitutions
Date: Fri, 07 Apr 2023 01:35:27 +0000
Message-ID: <225084.patch.d019e49c2cd5@nixpkgs.nixlore.dev>
In-Reply-To: <225084@nixpkgs.nixlore.dev>
References: <225084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225084/commits/d019e49c2cd53188b73cfe5ab7795fe6a8a545ef
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/howard-hinnant-date/default.nix            | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/howard-hinnant-date/default.nix b/pkgs/development/libraries/howard-hinnant-date/default.nix
index b69c903adf08..4f3e74f5d8a8 100644
--- a/pkgs/development/libraries/howard-hinnant-date/default.nix
+++ b/pkgs/development/libraries/howard-hinnant-date/default.nix
@@ -35,6 +35,15 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  # Tweaks to fix undefined variable substitutions
+  # https://github.com/HowardHinnant/date/pull/538#pullrequestreview-1373268697
+  postPatch = ''
+    substituteInPlace date.pc.in \
+      --replace '@CMAKE_INSTALL_LIB@' '@CMAKE_INSTALL_FULL_LIBDIR@' \
+      --replace '@CMAKE_INSTALL_INCLUDE@' '@CMAKE_INSTALL_FULL_INCLUDEDIR@' \
+      --replace '@PACKAGE_VERSION@' '${version}'
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
