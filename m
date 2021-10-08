From: "thomassdk" <thomassdk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] ulogd: init at 2.0.7
Date: Fri, 08 Oct 2021 15:48:09 +0000
Message-ID: <140994.patch.76bdd515c471@nixpkgs.nixlore.dev>
In-Reply-To: <140994@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994/commits/76bdd515c4710d22b6d0c3a6245e9fa3e3b89eeb
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ulogd/default.nix | 38 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/os-specific/linux/ulogd/default.nix

diff --git a/pkgs/os-specific/linux/ulogd/default.nix b/pkgs/os-specific/linux/ulogd/default.nix
new file mode 100644
index 000000000000..72793625a9a9
--- /dev/null
+++ b/pkgs/os-specific/linux/ulogd/default.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchurl, pkg-config, libnfnetlink,
+  libnetfilter_log, libnetfilter_conntrack, libnetfilter_acct,
+  libmnl }:
+
+stdenv.mkDerivation rec {
+  pname = "ulogd";
+  version = "2.0.7";
+
+  src = fetchurl {
+    url = "https://netfilter.org/projects/${pname}/files/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-mQoFSU2cFgKboKg/O3KU/AXHVlRrjWDRwVctwlJJqSs=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libnfnetlink libnetfilter_log libnetfilter_conntrack libnetfilter_acct libmnl
+  ];
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    $out/bin/ulogd -h > /dev/null
+  '';
+
+  meta = with lib; {
+    description = "A userspace logging daemon for netfilter/iptables related logging";
+    homepage = "https://www.netfilter.org/projects/ulogd/index.html";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ thomassdk ];
+    license = licenses.gpl2;
+    downloadPage = "https://www.netfilter.org/projects/ulogd/files/";
+    longDescription = ''
+      ulogd is a userspace logging daemon for netfilter/iptables related logging.
+      This includes per-packet logging of security violations,
+      per-packet logging for accounting, per-flow logging and flexible user-defined accounting.
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e71b94d340a..364f9bd7e5e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22160,6 +22160,8 @@ with pkgs;
 
   ugtrain = callPackage ../tools/misc/ugtrain { };
 
+  ulogd = callPackage ../os-specific/linux/ulogd { };
+
   untie = callPackage ../os-specific/linux/untie { };
 
   upower = callPackage ../os-specific/linux/upower { };
