From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: set localstatedir
Date: Fri, 26 Mar 2021 18:32:14 +0000
Message-ID: <117717.patch.5421e7d62646@nixpkgs.nixlore.dev>
In-Reply-To: <117717@nixpkgs.nixlore.dev>
References: <117717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117717/commits/5421e7d62646238f3efe5ae7d873fe9935ea2722
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/qemu/default.nix     |  2 ++
 .../qemu/do-not-create-local-statedir.patch           | 11 +++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/applications/virtualization/qemu/do-not-create-local-statedir.patch

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 84604c65579f..de571107babf 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -84,6 +84,7 @@ stdenv.mkDerivation rec {
   patches = [
     ./fix-qemu-ga.patch
     ./9p-ignore-noatime.patch
+    ./do-not-create-local-statedir.patch
   ] ++ optional nixosTestRunner ./force-uid0-on-9p.patch
     ++ optionals stdenv.hostPlatform.isMusl [
     (fetchpatch {
@@ -119,6 +120,7 @@ stdenv.mkDerivation rec {
       "--enable-docs"
       "--enable-tools"
       "--enable-guest-agent"
+      "--localstatedir=/var"
       "--sysconfdir=/etc"
     ]
     ++ optional numaSupport "--enable-numa"
diff --git a/pkgs/applications/virtualization/qemu/do-not-create-local-statedir.patch b/pkgs/applications/virtualization/qemu/do-not-create-local-statedir.patch
new file mode 100644
index 000000000000..0435843c1072
--- /dev/null
+++ b/pkgs/applications/virtualization/qemu/do-not-create-local-statedir.patch
@@ -0,0 +1,11 @@
+diff -Naur a/qga/meson.build b/qga/meson.build
+--- a/qga/meson.build
++++ b/qga/meson.build
+@@ -82,7 +82,6 @@
+     endif
+   endif
+ else
+-   install_subdir('run', install_dir: get_option('localstatedir'))
+ endif
+ 
+ alias_target('qemu-ga', all_qga)
