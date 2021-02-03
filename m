From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: add patch for CVE-2020-25637
Date: Wed, 03 Feb 2021 05:52:15 +0000
Message-ID: <111708.patch.dea45a4de2d7@nixpkgs.nixlore.dev>
In-Reply-To: <111708@nixpkgs.nixlore.dev>
References: <111708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111708/commits/dea45a4de2d71f40b9fb2066597a89118f9eb38c
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libvirt/default.nix | 22 ++++++++++++
 ...ent-set-ifname-to-NULL-after-freeing.patch | 34 +++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/libraries/libvirt/patches/0001-qemu-agent-set-ifname-to-NULL-after-freeing.patch

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 27f345a9c834..474b10d3b04e 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -33,6 +33,28 @@ in stdenv.mkDerivation rec {
         fetchSubmodules = true;
       };
 
+  patches = [
+    # Patches for CVE-2020-25637
+    (fetchpatch {
+      name = "libvirt-CVE-2020-25637-p1";
+      url = "https://libvirt.org/git/?p=libvirt.git;a=patch;h=955029bd0ad7ef96000f529ac38204a8f4a96401";
+      sha256 = "1diblx24spzyak4d94nmydfdyppc6zmw5qzja151llzwxic9a05k";
+    })
+    (fetchpatch {
+      name = "libvirt-CVE-2020-25637-p2";
+      url = "https://libvirt.org/git/?p=libvirt.git;a=patch;h=50864dcda191eb35732dbd80fb6ca251a6bba923";
+      sha256 = "1gz21hjaf02yqrx7ziyqsxcrrrf2fcw1h8py1rqkqbfcg146yn3y";
+    })
+    (fetchpatch {
+      name = "libvirt-CVE-2020-25637-p3";
+      url = "https://libvirt.org/git/?p=libvirt.git;a=patch;h=e4116eaa44cb366b59f7fe98f4b88d04c04970ad";
+      sha256 = "1m0408hnsyb8b7r88g2ykbfd0dc4971yndy07x7wkpzgayk1igjr";
+    })
+    # Part of the CVE-2020-25637 patches, but checked in to fix a merge conflict
+    # Modified from https://libvirt.org/git/?p=libvirt.git;a=commitdiff;h=a63b48c5ecef077bf0f909a85f453a605600cf05
+    ./patches/0001-qemu-agent-set-ifname-to-NULL-after-freeing.patch
+  ];
+
   nativeBuildInputs = [ makeWrapper pkgconfig docutils ] ++ optionals (!buildFromTarball) [ autoreconfHook ];
   buildInputs = [
     libxml2 gnutls perl python2 readline gettext libtasn1 libgcrypt yajl
diff --git a/pkgs/development/libraries/libvirt/patches/0001-qemu-agent-set-ifname-to-NULL-after-freeing.patch b/pkgs/development/libraries/libvirt/patches/0001-qemu-agent-set-ifname-to-NULL-after-freeing.patch
new file mode 100644
index 000000000000..e98bbd0e92ef
--- /dev/null
+++ b/pkgs/development/libraries/libvirt/patches/0001-qemu-agent-set-ifname-to-NULL-after-freeing.patch
@@ -0,0 +1,34 @@
+From 88002560d48ae7b778c6be5b8daa21ea443e52e1 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?J=C3=A1n=20Tomko?= <jtomko@redhat.com>
+Date: Fri, 18 Sep 2020 17:56:37 +0200
+Subject: [PATCH 4/4] qemu: agent: set ifname to NULL after freeing
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+CVE-2020-25637
+
+Signed-off-by: Ján Tomko <jtomko@redhat.com>
+Reported-by: Ilja Van Sprundel <ivansprundel@ioactive.com>
+Fixes: 0977b8aa071de550e1a013d35e2c72615e65d520
+Reviewed-by: Mauro Matteo Cascella <mcascell@redhat.com>
+Reviewed-by: Jiri Denemark <jdenemar@redhat.com>
+---
+ src/qemu/qemu_agent.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/qemu/qemu_agent.c b/src/qemu/qemu_agent.c
+index d7fcc869c6..31d3268d42 100644
+--- a/src/qemu/qemu_agent.c
++++ b/src/qemu/qemu_agent.c
+@@ -2166,6 +2166,7 @@ qemuAgentGetInterfaces(qemuAgentPtr agent,
+ 
+         /* Has to be freed for each interface. */
+         virStringListFree(ifname);
++        ifname = NULL;
+ 
+         /* as well as IP address which - moreover -
+          * can be presented multiple times */
+-- 
+2.30.0
+
