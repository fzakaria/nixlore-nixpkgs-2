From: "Soham S Gumaste" <sgumas2@uic.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] realmd: init at 0.17.0
Date: Mon, 11 Jul 2022 19:14:48 +0000
Message-ID: <181145.patch.36cdbc2ce36c@nixpkgs.nixlore.dev>
In-Reply-To: <181145@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145/commits/36cdbc2ce36cd836a08516ead3b3fc910627c30f
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/realmd/default.nix | 79 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/os-specific/linux/realmd/default.nix

diff --git a/pkgs/os-specific/linux/realmd/default.nix b/pkgs/os-specific/linux/realmd/default.nix
new file mode 100644
index 000000000000..22de4f2bae6b
--- /dev/null
+++ b/pkgs/os-specific/linux/realmd/default.nix
@@ -0,0 +1,79 @@
+{ stdenv
+, fetchFromGitLab
+, openldap
+, libkrb5
+, packagekit
+, polkit
+, libxslt
+, intltool
+, glib
+, pkg-config
+, systemd
+, autoreconfHook
+, samba
+, adcli
+, oddjob
+, sssd
+, bash
+}:
+
+stdenv.mkDerivation rec {
+
+  pname = "realmd";
+  version = "0.17.0";
+
+  srcs = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = "1c6q2a86kk2f1akzc36nh52hfwsmmc0mbp6ayyjxj4zsyk9zx5bf";
+  };
+
+  # I dont know how to include this as a shell script.
+  preConfigure = ''
+    substituteInPlace service/realmd-defaults.conf \
+    --replace "/usr/sbin/winbindd" "${samba}/sbin/winbindd"
+    substituteInPlace service/realmd-defaults.conf \
+    --replace "/usr/bin/net" "${samba}/sbin/net"
+    substituteInPlace service/realmd-defaults.conf \
+    --replace "/usr/sbin/adcli" "${adcli}/bin/adcli"
+    substituteInPlace service/realmd-defaults.conf \
+    --replace "/bin/bash" "${bash}/bin/bash"
+    substituteInPlace service/realmd-redhat.conf \
+    --replace "/usr/sbin/winbindd" "${samba}/sbin/winbindd"
+    substituteInPlace service/realmd-redhat.conf \
+    --replace "/usr/bin/wbinfo" "${samba}/bin/wbinfo"
+    substituteInPlace service/realmd-redhat.conf \
+    --replace "/usr/bin/net" "${samba}/sbin/net"
+    substituteInPlace service/realmd-redhat.conf \
+    --replace "/usr/sbin/authconfig" "${samba}/sbin/authconfig"
+    substituteInPlace service/realmd-redhat.conf \
+    --replace "/usr/sbin/adcli" "${adcli}/bin/adcli"
+    substituteInPlace service/realmd-redhat.conf \
+    --replace "/usr/sbin/oddjobd" "${oddjob}/sbin/oddjobd"
+    substituteInPlace service/realmd-redhat.conf \
+    --replace "/usr/libexec/oddjob/mkhomedir" "${oddjob}/libexec/oddjob/mkhomedir"
+    substituteInPlace service/realmd-redhat.conf \
+    --replace "/usr/sbin/sssd" "${sssd}/sbin/sssd"
+    substituteInPlace service/realmd-redhat.conf \
+    --replace "/usr/sbin/sss_cache" "${sssd}/sbin/sss_cache"
+    substituteInPlace service/realmd-redhat.conf \
+    --replace "/usr/bin/sh" "${bash}/bin/bash"
+    substituteInPlace service/realmd-redhat.conf \
+    --replace "/usr/bin/systemctl" "${systemd}/bin/systemctl"
+
+    cp service/realmd-redhat.conf service/realmd-nixos.conf
+  '';
+
+  nativeBuildInputs = [ autoreconfHook pkg-config];
+  buildInputs =
+    [ openldap libkrb5 polkit libxslt intltool glib systemd];
+
+  configureFlags = [
+    "--with-distro=nixos"
+    "--disable-doc"
+    "--sysconfdir=${placeholder "out"}/etc"
+    "--with-systemd-unit-dir=${placeholder "out"}/share/systemd"
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b1a53d77944..51e53139ccbb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12769,6 +12769,8 @@ with pkgs;
 
   reveal-md = callPackage ../tools/text/reveal-md { };
 
+  realmd = callPackage ../os-specific/linux/realmd { };
+
   rewritefs = callPackage ../os-specific/linux/rewritefs { };
 
   rdiff-backup = callPackage ../tools/backup/rdiff-backup { };
