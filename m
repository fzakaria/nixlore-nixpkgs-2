From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oscinventory-agent: init at 2.10.0
Date: Mon, 10 Jul 2023 15:05:01 +0000
Message-ID: <242659.patch.e447e37bd98d@nixpkgs.nixlore.dev>
In-Reply-To: <242659@nixpkgs.nixlore.dev>
References: <242659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242659/commits/e447e37bd98df68a5d781234b96b9999324a76f2
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/ocsinventory-agent/default.nix | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/tools/misc/ocsinventory-agent/default.nix

diff --git a/pkgs/tools/misc/ocsinventory-agent/default.nix b/pkgs/tools/misc/ocsinventory-agent/default.nix
new file mode 100644
index 000000000000..266d13a42a65
--- /dev/null
+++ b/pkgs/tools/misc/ocsinventory-agent/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, dmidecode
+, pciutils
+, perlPackages
+, shortenPerlShebang
+}:
+
+stdenv.mkDerivation rec {
+  version = "2.10.0";
+  pname = "ocsinventory-agent";
+
+  src = fetchFromGitHub {
+    owner = "OCSInventory-NG";
+    repo = "UnixAgent";
+    rev = "v${version}";
+    sha256 = "sha256-TBMnXAw0VbBq0rrU4WMjygqHiZO4qFOUi2NcsVp4eVE=";
+  };
+
+  nativeBuildInputs = [ ];
+  buildInputs = [
+    dmidecode
+    pciutils
+  ] ++ (with perlPackages; [
+    perl
+    IOSocketSSL
+    LWP
+    LWPProtocolHttps
+    NetIP
+    NetNetmask
+    NetSNMP
+    XMLSimple
+    ProcDaemon
+    ProcPIDFile
+  ]) ++ lib.optional stdenv.isDarwin shortenPerlShebang;
+
+  buildPhase = ''
+    env PERL_AUTOINSTALL=1 perl Makefile.PL
+  '';
+
+  outputs = [ "out" ];
+
+  meta = with lib; {
+    description = "An agent for ocsinventory NG";
+    homepage = "https://github.com/OCSInventory-NG/UnixAgent";
+    downloadPage = "https://github.com/OCSInventory-NG/UnixAgent/releases";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ totoroot ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae7e3454538e..6ef4e38bc30a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1187,6 +1187,8 @@ with pkgs;
 
   ociTools = callPackage ../build-support/oci-tools { };
 
+  ocsinventory-agent = callPackage ../tools/misc/ocsinventory-agent { };
+
   octant = callPackage ../applications/networking/cluster/octant { };
   octant-desktop = callPackage ../applications/networking/cluster/octant/desktop.nix { };
   starboard-octant-plugin = callPackage ../applications/networking/cluster/octant/plugins/starboard-octant-plugin.nix { };
