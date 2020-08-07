From: "ponycoder" <theponycoder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-cli: init at 2016-03-23
Date: Fri, 07 Aug 2020 16:16:04 +0000
Message-ID: <94874.patch.764de4224e77@nixpkgs.nixlore.dev>
In-Reply-To: <94874@nixpkgs.nixlore.dev>
References: <94874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94874/commits/764de4224e77bebc0e2a0c44871a946489dcde2e
X-GitHub-Login: notaLonelyDay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/telegram-cli/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix
new file mode 100644
index 000000000000..23935698f253
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, libevent, openssl, libgcrypt, zlib, readline, libconfig, lua, jansson, fetchgit }:
+stdenv.mkDerivation rec {
+  pname = "telegram-cli";
+  version = "2016-03-23";
+  src = fetchgit {
+    url = "https://github.com/vysheng/tg.git";
+    rev = "6547c0b21b977b327b3c5e8142963f4bc246187a";
+    sha256 = "1d4p6wkzdbp1p8wcj44cknhwddwkgd3px0ds7x0q19p0c0067y8m";
+    deepClone = true;
+  };
+  buildInputs = [
+                  libevent
+                  openssl
+                  libgcrypt
+                  zlib
+                  readline
+                  libconfig
+                  lua
+                  jansson
+                ];
+
+  installPhase =
+  ''
+    mkdir -p $out
+    cp -R bin $out
+  '';
+
+  CFLAGS="-Wno-cast-function-type";
+  configureFlags = [ "--disable-openssl" ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/vysheng/tg";
+    description = "Command-line interface for Telegram. Uses readline interface.";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94204a91d1c2..0cd2a7d5afda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22807,6 +22807,8 @@ in
 
   tdesktop = qt5.callPackage ../applications/networking/instant-messengers/telegram/tdesktop { };
 
+  telegram-cli = callPackage ../applications/networking/instant-messengers/telegram/telegram-cli { };
+
   telepathy-gabble = callPackage ../applications/networking/instant-messengers/telepathy/gabble { };
 
   telepathy-haze = callPackage ../applications/networking/instant-messengers/telepathy/haze {};
