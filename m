From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openboard: fix build with latest poppler
Date: Mon, 14 Feb 2022 21:55:59 +0000
Message-ID: <160055.patch.34c6860eeb90@nixpkgs.nixlore.dev>
In-Reply-To: <160055@nixpkgs.nixlore.dev>
References: <160055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160055/commits/34c6860eeb903967dc6d17cfe4af653307ee877e
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/openboard/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/graphics/openboard/default.nix b/pkgs/applications/graphics/openboard/default.nix
index b30dbab1570a..0786e8b34b7e 100644
--- a/pkgs/applications/graphics/openboard/default.nix
+++ b/pkgs/applications/graphics/openboard/default.nix
@@ -39,6 +39,9 @@ in mkDerivation rec {
       --replace '/usr/include/poppler' '${poppler.dev}/include/poppler'
   '';
 
+  # Fix build with poppler >= 22.01
+  qmakeFlags = [ "CONFIG+=c++17" "QMAKE_CXXFLAGS+=-std=c++17" ];
+
   nativeBuildInputs = [ qmake copyDesktopItems ];
 
   buildInputs = [
