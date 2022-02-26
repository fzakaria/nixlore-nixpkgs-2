From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mips64el: bootstrap-files
Date: Sat, 26 Feb 2022 06:44:40 +0000
Message-ID: <161927.patch.45909d028dd2@nixpkgs.nixlore.dev>
In-Reply-To: <161927@nixpkgs.nixlore.dev>
References: <161927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161927/commits/45909d028dd2908227439c23191df180fff3bc6b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/bootstrap-files/mips64el.nix | 12 ++++++++++++
 pkgs/stdenv/linux/default.nix                  |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/stdenv/linux/bootstrap-files/mips64el.nix

diff --git a/pkgs/stdenv/linux/bootstrap-files/mips64el.nix b/pkgs/stdenv/linux/bootstrap-files/mips64el.nix
new file mode 100644
index 000000000000..004feb5a9e28
--- /dev/null
+++ b/pkgs/stdenv/linux/bootstrap-files/mips64el.nix
@@ -0,0 +1,12 @@
+{
+  busybox = import <nix/fetchurl.nix> {
+    url = "file:///nix/store/5xy00yds18lycmcm3qzwaxpybqkhbyx9-stdenv-bootstrap-tools-mips64el-linux-gnuabi64/on-server/busybox";
+    sha256 = "sha256-0K3Cz+uoG3J8Lfjz8i7NTFujnyKklp9d+NBnLPFAH0I=";
+    executable = true;
+  };
+
+  bootstrapTools = import <nix/fetchurl.nix> {
+    url = "file:///nix/store/5xy00yds18lycmcm3qzwaxpybqkhbyx9-stdenv-bootstrap-tools-mips64el-linux-gnuabi64/on-server/bootstrap-tools.tar.xz";
+    sha256 = "sha256-So+8RJ+omB9V2I46Z/sbHiFsOVTW4wIscYr3SXxVz8o=";
+  };
+}
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index d2c28b97ff93..44628f360a54 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -15,6 +15,7 @@
       armv6l-linux = import ./bootstrap-files/armv6l.nix;
       armv7l-linux = import ./bootstrap-files/armv7l.nix;
       aarch64-linux = import ./bootstrap-files/aarch64.nix;
+      mips64el-linux = import ./bootstrap-files/mips64el.nix;
       mipsel-linux = import ./bootstrap-files/loongson2f.nix;
       riscv64-linux = import ./bootstrap-files/riscv64.nix;
     };
@@ -22,6 +23,7 @@
       aarch64-linux = import ./bootstrap-files/aarch64-musl.nix;
       armv6l-linux  = import ./bootstrap-files/armv6l-musl.nix;
       x86_64-linux  = import ./bootstrap-files/x86_64-musl.nix;
+      mips64el-linux = import ./bootstrap-files/mips64el.nix;
     };
   };
 
