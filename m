From: "jakobrs" <jakobrs100@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install: add --no-local-copy option
Date: Thu, 04 Feb 2021 18:48:07 +0000
Message-ID: <111950.patch.d9888dd7fda4@nixpkgs.nixlore.dev>
In-Reply-To: <111950@nixpkgs.nixlore.dev>
References: <111950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111950/commits/d9888dd7fda42be3589683e737339d14c6be48bd
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/man-nixos-install.xml         | 17 +++++++++++++++++
 nixos/modules/installer/tools/nixos-install.sh |  9 ++++++++-
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/man-nixos-install.xml b/nixos/doc/manual/man-nixos-install.xml
index 91542d37cbd5..984e7985dffc 100644
--- a/nixos/doc/manual/man-nixos-install.xml
+++ b/nixos/doc/manual/man-nixos-install.xml
@@ -80,6 +80,12 @@
     </arg>
    </arg>
 
+   <arg>
+    <arg choice='plain'>
+     <option>--no-local-copy</option>
+    </arg>
+   </arg>
+
    <arg>
     <group choice='req'>
     <arg choice='plain'>
@@ -296,6 +302,17 @@
      </para>
     </listitem>
    </varlistentry>
+   <varlistentry>
+    <term>
+     <option>--no-local-copy</option>
+    </term>
+    <listitem>
+     <para>
+      Does <emphasis>not</emphasis> add the installation medium's store as an extra
+      substituter during installation.
+     </para>
+    </listitem>
+   </varlistentry>
    <varlistentry>
     <term>
      <option>--show-trace</option>
diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index 9d49d4055e43..f2ee3abb7057 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -64,6 +64,9 @@ while [ "$#" -gt 0 ]; do
         --no-bootloader)
             noBootLoader=1
             ;;
+        --no-local-copy)
+            noLocalCopy=1
+            ;;
         --show-trace|--impure|--keep-going)
             extraBuildFlags+=("$i")
             ;;
@@ -140,7 +143,11 @@ trap 'rm -rf $tmpdir' EXIT
 # store temporary files on target filesystem by default
 export TMPDIR=${TMPDIR:-$tmpdir}
 
-sub="auto?trusted=1"
+if [[ -z "$noLocalCopy" ]]; then
+  sub="auto?trusted=1"
+else
+  sub=""
+fi
 
 # Build the system configuration in the target filesystem.
 if [[ -z $system ]]; then
