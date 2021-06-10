From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcp: Update config.guess in bundled BIND source tree
Date: Thu, 10 Jun 2021 02:17:25 +0000
Message-ID: <126434.patch.a0d2ff602874@nixpkgs.nixlore.dev>
In-Reply-To: <126434@nixpkgs.nixlore.dev>
References: <126434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126434/commits/a0d2ff60287492be9e565142a4fc7eb24b57e7cb
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dhcp/bind-config-files.patch | 13 +++++++++++++
 pkgs/tools/networking/dhcp/default.nix             |  3 +++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/tools/networking/dhcp/bind-config-files.patch

diff --git a/pkgs/tools/networking/dhcp/bind-config-files.patch b/pkgs/tools/networking/dhcp/bind-config-files.patch
new file mode 100644
index 000000000000..5a69e30fc1b3
--- /dev/null
+++ b/pkgs/tools/networking/dhcp/bind-config-files.patch
@@ -0,0 +1,13 @@
+diff --git a/bind/Makefile.in b/bind/Makefile.in
+index 8fe8883f..29d81a94 100644
+--- a/bind/Makefile.in
++++ b/bind/Makefile.in
+@@ -42,6 +42,8 @@ bind1:
+ 		echo ${bindsrcdir} already unpacked... ;  \
+ 	else                                              \
+ 		gunzip -c bind.tar.gz | tar xf - ;        \
++		cp ../config.guess bind*/config.guess; \
++		cp ../config.sub bind*/config.sub; \
+ 	fi
+ 
+ # Configure the libraries
diff --git a/pkgs/tools/networking/dhcp/default.nix b/pkgs/tools/networking/dhcp/default.nix
index 5a531bddcaff..a1b43f7bb5fc 100644
--- a/pkgs/tools/networking/dhcp/default.nix
+++ b/pkgs/tools/networking/dhcp/default.nix
@@ -32,6 +32,9 @@ stdenv.mkDerivation rec {
         url = "https://gitlab.isc.org/isc-projects/dhcp/-/commit/46d101b97c5a3b19a3f63f7b60e5f88994a64e22.patch";
         sha256 = "1y3nsmqjzcg4bhp1xmqp47v7rkl3bpcildkx6mlrg255yvxapmdp";
       })
+
+      # Update config.guess in bundled BIND
+      ./bind-config-files.patch
     ];
 
   nativeBuildInputs = [ perl makeWrapper ];
