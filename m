From: "thomassdk" <thomassdk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] arptables: init at 0.0.5
Date: Fri, 08 Oct 2021 15:48:16 +0000
Message-ID: <140994.patch.5fab3c9f720b@nixpkgs.nixlore.dev>
In-Reply-To: <140994@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994/commits/5fab3c9f720bed32bed907f70e79c08f41d4c851
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/arptables/default.nix | 30 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  3 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/os-specific/linux/arptables/default.nix

diff --git a/pkgs/os-specific/linux/arptables/default.nix b/pkgs/os-specific/linux/arptables/default.nix
new file mode 100644
index 000000000000..f8b36351780e
--- /dev/null
+++ b/pkgs/os-specific/linux/arptables/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchzip }:
+
+stdenv.mkDerivation rec {
+  pname = "arptables";
+  version = "0.0.5";
+
+  src = fetchzip {
+    url = "http://ftp.netfilter.org/pub/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "MWyU8I+rRpUHKsk7qEF0c6otJcx4jKY0AGz3ZmFFPPY=";
+  };
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Administration tool for arp packet filtering";
+    homepage = "https://git.netfilter.org/arptables/";
+    downloadPage = "http://ftp.netfilter.org/pub/arptables";
+    mainProgram = "arptables-legacy";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    longDescription = ''
+      arptables is a user space tool, it is used to set up and maintain the tables of ARP rules in the Linux kernel.
+      These rules inspect the ARP frames which they see.
+      arptables is analogous to the iptables user space tool,
+      but arptables is less complicated.
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 364f9bd7e5e8..9642c2dce1f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -181,6 +181,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
 
+  arptables = arptables-legacy;
+  arptables-legacy = callPackage ../os-specific/linux/arptables { };
+
   fiche = callPackage ../servers/fiche { };
 
   fishnet = callPackage ../servers/fishnet { };
