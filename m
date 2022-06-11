From: "Winston Weinert" <winston@ml1.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hw-probe: init at 1.6.4
Date: Sat, 11 Jun 2022 06:45:20 +0000
Message-ID: <177254.patch.cbc7665e9228@nixpkgs.nixlore.dev>
In-Reply-To: <177254@nixpkgs.nixlore.dev>
References: <177254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177254/commits/cbc7665e9228d53adb8a4bafbf7f1084ad43c43e
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  7 +++++
 pkgs/tools/system/hw-probe/default.nix | 42 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/tools/system/hw-probe/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 30af6fb59491..ba4f0476470b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14801,4 +14801,11 @@
     github = "npatsakula";
     githubId = 23001619;
   };
+  winny = {
+    name = "Winston Weinert";
+    email = "nixpkgs@winny.tech";
+    matrix = "@winny:matrix.org";
+    github = "winny-";
+    githubId = 3893828;
+  };
 }
diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
new file mode 100644
index 000000000000..4f054a62e0a9
--- /dev/null
+++ b/pkgs/tools/system/hw-probe/default.nix
@@ -0,0 +1,42 @@
+{ lib, stdenv, fetchFromGitHub, makeWrapper, perl, perlPackages, dmidecode, edid-decode
+, smartmontools , xz, curl, hwinfo, pciutils, usbutils, iproute2, util-linux
+}:
+let
+    prefixPath = programs:
+      "--prefix PATH ':' '${lib.makeBinPath programs}'";
+    programs = [ dmidecode edid-decode smartmontools xz curl hwinfo pciutils usbutils iproute2 util-linux ];
+in stdenv.mkDerivation rec {
+  pname = "hw-probe";
+  version = "1.6.4";
+
+  src = fetchFromGitHub {
+    owner = "linuxhw";
+    repo = "hw-probe";
+    rev = version;
+    sha256 = "028wnhrbn10lfxwmcpzdbz67ygldimv7z1k1bm64ggclykvg5aim";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  propagatedBuildInputs = [ perl perlPackages.DigestSHA1 ];
+  buildInputs = [ perl perlPackages.DigestSHA1 ];
+
+  installPhase = ''
+    make install "prefix=$out"
+    wrapProgram $out/bin/hw-probe \
+      ${prefixPath programs}
+  '';
+
+  meta = with lib; {
+    description = "A tool to probe for hardware and upload result to the Linux Hardware Database";
+    longDescription = ''
+      Hardware Probe Tool is a tool to probe for hardware, check it's
+      operability and find drivers. The probes are uploaded to the Linux
+      hardware database. See https://linux-hardware.org for more information.
+    '';
+    homepage = "https://github.com/linuxhw/hw-probe/";
+    changelog = "https://github.com/linuxhw/hwprobe/blob/${version}/NEWS.md";
+    license = licenses.lgpl21Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ winny ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17fd806562a0..7c91a3c6d708 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35445,4 +35445,6 @@ with pkgs;
   honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
 
   mictray = callPackage ../tools/audio/mictray { };
+
+  hw-probe = callPackage ../tools/system/hw-probe { };
 }
