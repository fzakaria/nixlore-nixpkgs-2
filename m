From: "2b" <2b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixiewps: change owner's github username
Date: Sat, 23 Jul 2022 16:41:45 +0000
Message-ID: <182605.patch.f0831610aba7@nixpkgs.nixlore.dev>
In-Reply-To: <182605@nixpkgs.nixlore.dev>
References: <182605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182605/commits/f0831610aba745f0a907cff7614b8b97243a1be8
X-GitHub-Login: 2b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pixiewps/default.nix | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/tools/networking/pixiewps/default.nix

diff --git a/pkgs/tools/networking/pixiewps/default.nix b/pkgs/tools/networking/pixiewps/default.nix
new file mode 100644
index 000000000000..e1f66c931ecf
--- /dev/null
+++ b/pkgs/tools/networking/pixiewps/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "pixiewps";
+  version = "1.2.2";
+  src = fetchFromGitHub {
+    owner = "wiire-a";
+    repo = "pixiewps";
+    rev = "v${version}";
+    sha256 = "09znnj7p8cks7zxzklkdm4zy2qnp92vhngm9r0zfgawnl2b4r2aw";
+  };
+
+  preBuild = ''
+    cd src
+    substituteInPlace Makefile --replace "\$(DESTDIR)/usr" "$out"
+    substituteInPlace Makefile --replace "/local" ""
+  '';
+
+  meta = {
+    description = "An offline WPS bruteforce utility";
+    homepage = "https://github.com/wiire-a/pixiewps";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.nico202 ];
+    platforms = lib.platforms.all;
+  };
+}
