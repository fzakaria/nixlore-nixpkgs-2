From: "Lahfa Samy" <samy@lahfa.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add note/warning about wipefsn if older filesystem signatures were left
Date: Sat, 01 Oct 2022 15:43:42 +0000
Message-ID: <193929.patch.b827d9dc5f11@nixpkgs.nixlore.dev>
In-Reply-To: <193929@nixpkgs.nixlore.dev>
References: <193929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193929/commits/b827d9dc5f1109bcd8c25098b7fbb1ee8d65535f
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Ran nixos/doc/manual/md-to-db.sh
---
 .../from_md/installation/installing.chapter.xml     | 13 +++++++++++++
 nixos/doc/manual/installation/installing.chapter.md |  8 ++++++++
 2 files changed, 21 insertions(+)

diff --git a/nixos/doc/manual/from_md/installation/installing.chapter.xml b/nixos/doc/manual/from_md/installation/installing.chapter.xml
index e0ff368b800c..6b3cb074f8d2 100644
--- a/nixos/doc/manual/from_md/installation/installing.chapter.xml
+++ b/nixos/doc/manual/from_md/installation/installing.chapter.xml
@@ -209,6 +209,19 @@ OK
 </programlisting>
         </listitem>
       </orderedlist>
+      <note>
+        <para>
+          It can be recommended to run a <literal>wipefs -a</literal> on
+          the boot ESP partition, in order to remove any left
+          signatures, if any previous mkfs was run on the ESP. Failling
+          to do so will lead to a failure in any bootloader installation
+          during <literal>nixos-install</literal>. GRUB will fail when
+          calling <literal>blkid</literal> with the error
+          <literal>Unknown filesystem</literal>,
+          <literal>systemd-boot</literal> also fails with another kind
+          of error.
+        </para>
+      </note>
       <para>
         Once complete, you can follow with
         <xref linkend="sec-installation-partitioning-formatting" />.
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index b1e58b14b783..04fedb7746e9 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -157,6 +157,14 @@ update /etc/fstab.
     # parted /dev/sda -- set 3 esp on
     ```
 
+::: {.note}
+It can be recommended to run a `wipefs -a` on the boot ESP partition, in order to
+remove any left signatures, if any previous mkfs was run on the ESP. Failling to
+do so will lead to a failure in any bootloader installation during `nixos-install`.
+GRUB will fail when calling `blkid` with the error `Unknown filesystem`, `systemd-boot`
+also fails with another kind of error.
+:::
+
 Once complete, you can follow with
 [](#sec-installation-partitioning-formatting).
 
