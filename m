From: "Rafael" <104688305+rafa-dot-el@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ta-lib: init at 0.4.0
Date: Fri, 16 Dec 2022 08:43:15 +0000
Message-ID: <206363.patch.d1eca0bf6cf0@nixpkgs.nixlore.dev>
In-Reply-To: <206363@nixpkgs.nixlore.dev>
References: <206363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206363/commits/d1eca0bf6cf04326b746c60e187bc8fca753c859
X-GitHub-Login: rafa-dot-el
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ta-lib/default.nix | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/ta-lib/default.nix

diff --git a/pkgs/development/libraries/ta-lib/default.nix b/pkgs/development/libraries/ta-lib/default.nix
new file mode 100644
index 000000000000..57e3f34bc646
--- /dev/null
+++ b/pkgs/development/libraries/ta-lib/default.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config }:
+
+stdenv.mkDerivation rec {
+  name = "ta-lib";
+  version = "0.4.0";
+  src = fetchFromGitHub {
+    owner = "rafa-dot-el";
+    repo = "talib";
+    rev = "${version}";
+    sha256 = "sha256-bIzN8f9ZiOLaVzGAXcZUHUh/v9z1U+zY+MnyjJr1lSw=";
+  };
+
+  nativeBuildInputs = [ pkg-config autoreconfHook ];
+  hardeningDisable = [ "format" ];
+
+  meta = with lib; {
+    description =
+      "TA-Lib is a library that provides common functions for the technical analysis of financial market data.";
+    homepage = "https://ta-lib.org/";
+    license = lib.licenses.bsd3;
+
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ rafael ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 051ba73e7412..0b9b8b2a30ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22851,6 +22851,8 @@ with pkgs;
 
   tageditor = libsForQt5.callPackage ../applications/audio/tageditor { };
 
+  ta-lib = callPackage ../development/libraries/ta-lib { };
+
   taglib = callPackage ../development/libraries/taglib { };
 
   taglib_extras = callPackage ../development/libraries/taglib-extras { };
