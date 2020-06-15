From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tme: init at 0.12beta37
Date: Mon, 15 Jun 2020 12:02:33 +0000
Message-ID: <90469.patch.659efcbf47a5@nixpkgs.nixlore.dev>
In-Reply-To: <90469@nixpkgs.nixlore.dev>
References: <90469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90469/commits/659efcbf47a5ed7d8833c78c3fa866a07648363b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/tme/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/misc/emulators/tme/default.nix

diff --git a/pkgs/misc/emulators/tme/default.nix b/pkgs/misc/emulators/tme/default.nix
new file mode 100644
index 000000000000..8517069ba49c
--- /dev/null
+++ b/pkgs/misc/emulators/tme/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl, nettools, pkgconfig, gtk3, libtool, perl }:
+
+stdenv.mkDerivation rec {
+  pname = "tme";
+  version = "0.12beta37";
+
+  src = fetchurl {
+    url = "http://phabrics.com/tme-${version}.tar.xz";
+    sha256 = "15x7as9daxjc6cwa099q9jldzzsvfdjc22ml83814mp3fnlizji2";
+  };
+
+  buildInputs = [ gtk3 libtool ];
+  nativeBuildInputs = [ nettools pkgconfig perl ];
+
+  preConfigure = ''
+    substituteInPlace tmesh/Makefile.in \
+      --replace "\$(MAKE) \$(AM_MAKEFLAGS) install-exec-hook" "\$(MAKE) \$(AM_MAKEFLAGS)"
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 934575e01ecf..7372a62a7625 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7065,6 +7065,8 @@ in
 
   tmate-ssh-server = callPackage ../servers/tmate-ssh-server { };
 
+  tme = callPackage ../misc/emulators/tme { };
+
   tmpwatch = callPackage ../tools/misc/tmpwatch  { };
 
   tmux = callPackage ../tools/misc/tmux { };
