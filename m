From: "TheBlackBeans" <23179762+TheBlackBeans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update installing.xml
Date: Mon, 12 Apr 2021 15:18:20 +0000
Message-ID: <119234.patch.f996514ac563@nixpkgs.nixlore.dev>
In-Reply-To: <119234@nixpkgs.nixlore.dev>
References: <119234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119234/commits/f996514ac56310c9d47f20a8fb3a62585ad10743
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding an instruction for Legacy Boot partition making: setting the bootable flag. Also added comment about ignoring a warning that `parted` shows, but that is not problematic.
---
 nixos/doc/manual/installation/installing.xml | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 02f6bd6bed4e..b7238372728d 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -171,7 +171,7 @@
     <note>
      <para>
       You can safely ignore <command>parted</command>'s informational message
-      about needing to update /etc/fstab.
+      about needing to update /etc/fstab and about partition alignment.
      </para>
     </note>
    </para>
@@ -191,6 +191,12 @@
 <screen language="commands"><prompt># </prompt>parted /dev/sda -- mkpart primary 1MiB -8GiB</screen>
       </para>
      </listitem>
+     <listitem>
+      <para>
+       Set it bootable. NixOS won't be able to boot if you don't set this flag.
+       <screen language="command"><prompt># </prompt>parted /dev/sda -- set 1 boot on</screen>
+      </para>
+     </listitem>
      <listitem>
       <para>
        Finally, add a <emphasis>swap</emphasis> partition. The size required
