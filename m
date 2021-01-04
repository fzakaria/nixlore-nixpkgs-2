From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/34] accountservice_0642: init at 0.6.42
Date: Mon, 04 Jan 2021 02:49:20 +0000
Message-ID: <108366.patch.402ef0d55fde@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/402ef0d55fde18203c3b9d25ccd8f28add7ca5af
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for upcoming system-settings
---
 .../libraries/accountsservice/0.6.42.nix      | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/libraries/accountsservice/0.6.42.nix

diff --git a/pkgs/development/libraries/accountsservice/0.6.42.nix b/pkgs/development/libraries/accountsservice/0.6.42.nix
new file mode 100644
index 000000000000..0b44c9947959
--- /dev/null
+++ b/pkgs/development/libraries/accountsservice/0.6.42.nix
@@ -0,0 +1,69 @@
+  # system-settings depends on older accountsservice version with specific patches
+  # expression mostly copied from https://github.com/NixOS/nixpkgs/commit/755be7ef793cd29394d821e72656ac0276ea1c9b
+  # https://github.com/ubports/system-settings/issues/65
+  { stdenv, fetchurl, fetchzip, fetchpatch, pkg-config, glib, intltool, makeWrapper, shadow
+, libtool, gobject-introspection, polkit, systemd, coreutils }:
+
+let
+  ubuntu-patches = fetchzip {
+    url = "https://launchpad.net/ubuntu/+archive/primary/+sourcefiles/accountsservice/0.6.45-1ubuntu1.3/accountsservice_0.6.45-1ubuntu1.3.debian.tar.xz";
+    sha256 = "173vzx20x2jpax1mq80i4gn61c0l1z8aq3zyh6cr8d5w88l2ycl0";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "accountsservice";
+  version = "0.6.42";
+
+  outputs = [ "out" "dev" ];
+
+  src = fetchurl {
+    url = "https://www.freedesktop.org/software/${pname}/${pname}-${version}.tar.xz";
+    sha256 = "0zh0kjpdc631qh36plcgpwvnmh9wj8l5cki3aw5r09w6y7198r75";
+  };
+
+  nativeBuildInputs = [ pkg-config intltool libtool makeWrapper ];
+
+  buildInputs = [ glib gobject-introspection polkit systemd ];
+
+  configureFlags = [ "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
+                     "--localstatedir=/var" ];
+  prePatch = ''
+    substituteInPlace src/daemon.c --replace '"/usr/sbin/useradd"' '"${shadow}/bin/useradd"' \
+                                   --replace '"/usr/sbin/userdel"' '"${shadow}/bin/userdel"'
+    substituteInPlace src/user.c   --replace '"/usr/sbin/usermod"' '"${shadow}/bin/usermod"' \
+                                   --replace '"/usr/bin/chage"' '"${shadow}/bin/chage"' \
+                                   --replace '"/usr/bin/passwd"' '"${shadow}/bin/passwd"' \
+                                   --replace '"/bin/cat"' '"${coreutils}/bin/cat"'
+  '';
+
+  patches = [
+    ("${ubuntu-patches}/patches/0001-formats-locale-property.patch")
+    ("${ubuntu-patches}/patches/0007-add-lightdm-support.patch")
+    ("${ubuntu-patches}/patches/0011-add-background-file-support.patch")
+    ("${ubuntu-patches}/patches/0016-add-input-sources-support.patch")
+    ("${ubuntu-patches}/patches/0001-Move-cache-cleanup-out-into-a-common-function-and-cl.patch")
+    ("${ubuntu-patches}/patches/0015-debian-nologin-path.patch")
+    ("${ubuntu-patches}/patches/CVE-2018-14036.patch")
+
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/NixOS/nixpkgs/755be7ef793cd29394d821e72656ac0276ea1c9b/pkgs/development/libraries/accountsservice/no-create-dirs.patch";
+      sha256 = "1rk2kyk49jk0bk14qv1l48vnqbxi4ykb2wmhy8i4j0gcdyi8lzqx";
+    })
+    # ./Add-nixbld-to-user-blacklist.patch ?
+    ./Disable-methods-that-change-files-in-etc.patch
+  ];
+
+  preFixup = ''
+    wrapProgram "$out/libexec/accounts-daemon" \
+      --run "${coreutils}/bin/mkdir -p /var/lib/AccountsService/users" \
+      --run "${coreutils}/bin/mkdir -p /var/lib/AccountsService/icons"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "D-Bus interface for user account query and manipulation";
+    homepage = "https://www.freedesktop.org/wiki/Software/AccountsService";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ pSub ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4d2f721c7b7..0016619e599d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12465,6 +12465,7 @@ in
 
   abseil-cpp = callPackage ../development/libraries/abseil-cpp { };
 
+  accountsservice_0642 = callPackage ../development/libraries/accountsservice/0.6.42.nix { };
   accountsservice = callPackage ../development/libraries/accountsservice { };
 
   acl = callPackage ../development/libraries/acl { };
