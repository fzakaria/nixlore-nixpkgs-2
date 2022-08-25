From: "Benjamin Sayers" <bsayers2302@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/docs: updated MBR partitioning steps
Date: Thu, 25 Aug 2022 19:22:15 +0000
Message-ID: <188314.patch.0c59d1f2a379@nixpkgs.nixlore.dev>
In-Reply-To: <188314@nixpkgs.nixlore.dev>
References: <188314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188314/commits/0c59d1f2a3799c6004435b91d682b4448511ea3c
X-GitHub-Login: diffusedlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/from_md/installation/installing.chapter.xml   | 9 +++++++++
 nixos/doc/manual/installation/installing.chapter.md      | 8 +++++++-
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/from_md/installation/installing.chapter.xml b/nixos/doc/manual/from_md/installation/installing.chapter.xml
index 0112458674b5..59a11fdfe275 100644
--- a/nixos/doc/manual/from_md/installation/installing.chapter.xml
+++ b/nixos/doc/manual/from_md/installation/installing.chapter.xml
@@ -243,6 +243,15 @@ OK
           </para>
           <programlisting>
 # parted /dev/sda -- mkpart primary 1MB -8GB
+</programlisting>
+        </listitem>
+        <listitem>
+          <para>
+            Set the <emphasis>root</emphasis> partition’s boot flag to
+            on. This allows the disk to be booted from.
+          </para>
+          <programlisting>
+# parted /dev/sda -- set 1 boot on
 </programlisting>
         </listitem>
         <listitem>
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 7254f9d18406..d4c0e74939d1 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -183,7 +183,13 @@ update /etc/fstab.
     # parted /dev/sda -- mkpart primary 1MB -8GB
     ```
 
-3.  Finally, add a *swap* partition. The size required will vary
+3.  Set the *root* partition's boot flag to on. This allows the disk to be booted from.
+
+    ```ShellSession
+    # parted /dev/sda -- set 1 boot on
+    ```
+
+4.  Finally, add a *swap* partition. The size required will vary
     according to needs, here a 8GiB one is created.
 
     ```ShellSession
