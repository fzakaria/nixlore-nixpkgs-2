From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt-6/modules/qtbase.nix: drop systemd from buildInputs if !systemdSupport
Date: Tue, 20 Sep 2022 10:18:09 +0000
Message-ID: <192057.patch.e665d5c12398@nixpkgs.nixlore.dev>
In-Reply-To: <192057@nixpkgs.nixlore.dev>
References: <192057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192057/commits/e665d5c12398a91bc5ee90e852c54552cefcbba5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtbase.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index 07070438b94f..93801ae51a3f 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -130,7 +130,9 @@ stdenv.mkDerivation rec {
     unixODBCDrivers.mariadb
   ] ++ lib.optionals stdenv.isLinux [
     util-linux
+  ] ++ lib.optionals systemdSupport [
     systemd
+  ] ++ [
     mtdev
     lksctp-tools
     libselinux
