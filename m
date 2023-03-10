From: "mar-jac" <55053226+mar-jac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Add tmpreaper.
Date: Fri, 10 Mar 2023 22:06:01 +0000
Message-ID: <220565.patch.494c93a93c66@nixpkgs.nixlore.dev>
In-Reply-To: <220565@nixpkgs.nixlore.dev>
References: <220565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220565/commits/494c93a93c662aad659053bb1225fb8edf8d0068
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for tmpreaper for macOS:

https://formulae.brew.sh/formula/tmpreaper
---
 pkgs/tools/misc/tmpreaper/default.nix | 34 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/misc/tmpreaper/default.nix

diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
new file mode 100644
index 000000000000..5431b3ca5495
--- /dev/null
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, autoreconfHook, e2fsprogs }:
+
+stdenv.mkDerivation rec {
+  name = "tmpreaper-${version}";
+  version = "1.6.17";
+
+  src = fetchurl {
+    url = "https://deb.debian.org/debian/pool/main/t/tmpreaper/tmpreaper_${version}.orig.tar.gz";
+    sha256 = "1ca94d156eb68160ec9b6ed8b97d70fbee996de21437f0cf7d0c3b46709fecbc";
+  };
+
+  homepage = "https://packages.debian.org/sid/tmpreaper";
+  license = "GPL-2.0-only";
+
+  dependsBuild = [ autoreconfHook ];
+  dependsRun = [ e2fsprogs ];
+
+  buildInputs = [ autoreconfHook ];
+
+  preConfigure = ''
+    autoreconf -vfi
+  '';
+
+  configureFlags = [ "--prefix=${prefix}" "--sysconfdir=${etc}" ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Clean up files in directories based on their age";
+    homepage = homepage;
+    license = license;
+    platforms = [ "x86_64-linux" "aarch64-linux" "darwin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca2740c734fb..676d03629604 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12761,6 +12761,8 @@ with pkgs;
 
   tmpwatch = callPackage ../tools/misc/tmpwatch  { };
 
+  tmpreaper = callPackage ../tools/misc/tmpreaper { };
+
   tmpmail = callPackage ../applications/networking/tmpmail { };
 
   tmux = callPackage ../tools/misc/tmux { };
