From: "Joerie de Gram" <j.de.gram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmware-workstation: 16.2.3 -> 16.2.4
Date: Sat, 10 Dec 2022 12:32:33 +0000
Message-ID: <205456.patch.d79996799781@nixpkgs.nixlore.dev>
In-Reply-To: <205456@nixpkgs.nixlore.dev>
References: <205456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205456/commits/d79996799781364bdff55e1b6427c3cf9c054088
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/vmware-workstation/default.nix         | 8 ++++----
 pkgs/os-specific/linux/vmware/default.nix                 | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)
 mode change 100755 => 100644 pkgs/applications/virtualization/vmware-workstation/default.nix

diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
old mode 100755
new mode 100644
index 0863eae3bb04..8b861bb69960
--- a/pkgs/applications/virtualization/vmware-workstation/default.nix
+++ b/pkgs/applications/virtualization/vmware-workstation/default.nix
@@ -49,8 +49,8 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "vmware-workstation";
-  version = "16.2.3";
-  build = "19376536";
+  version = "16.2.4";
+  build = "20089737";
 
   buildInputs = [
     libxslt
@@ -76,8 +76,8 @@ stdenv.mkDerivation rec {
     ++ lib.optionals enableInstaller [ sqlite bzip2 ];
 
   src = fetchurl {
-    url = "https://download3.vmware.com/software/WKST-1623-LX-New/VMware-Workstation-Full-${version}-${build}.x86_64.bundle";
-    sha256 = "sha256-+JE1KnRfawcaBannIyEr1TNZTF7YXRYYaFMVq0/erbM=";
+    url = "https://download3.vmware.com/software/WKST-1624-LX/VMware-Workstation-Full-${version}-${build}.x86_64.bundle";
+    sha256 = "sha256-LkZwjbRmMO3JbNsRUU1eM49TAMRvUakBMumkzRHD88A=";
   };
 
   unpackPhase = ''
diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
index ecc43bf3f3a9..7f5689d33743 100644
--- a/pkgs/os-specific/linux/vmware/default.nix
+++ b/pkgs/os-specific/linux/vmware/default.nix
@@ -7,8 +7,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "mkubecek";
     repo = "vmware-host-modules";
-    rev = "w${vmware-workstation.version}-k5.18";
-    sha256 = "sha256-sAeCjaSrBXGP5szfCY5CpMrGwzCw4aM67EN+YfA3AWA=";
+    rev = "d9244035eb0638ea4602f3e50beb5d9a7f441d03"; # tip of branch workstation-16.2.4
+    sha256 = "sha256-SJhHfHxxhOlX2s2Nia5n+HB+/Th4fMDgxQjN/JHWKVc=";
   };
 
   hardeningDisable = [ "pic" ];
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/mkubecek/vmware-host-modules";
     license = licenses.gpl2Only;
     platforms = [ "x86_64-linux" ];
-    broken = (kernel.kernelOlder "5.5" && kernel.isHardened) || kernel.kernelAtLeast "5.19";
+    broken = (kernel.kernelOlder "5.5" && kernel.isHardened);
     maintainers = with maintainers; [ deinferno ];
   };
 }
