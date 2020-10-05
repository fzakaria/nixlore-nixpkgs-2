From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grub-install: execute prepare commands earlier
Date: Mon, 05 Oct 2020 10:58:38 +0000
Message-ID: <99618.patch.7e645d1e1731@nixpkgs.nixlore.dev>
In-Reply-To: <99618@nixpkgs.nixlore.dev>
References: <99618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99618/commits/7e645d1e1731e6c63d80042a6a2b942b02007dc6
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the extraPrepareConfig commands where exectued after the grub
entries were generated. With this new location we can run commands
before the initrd appender scripts is executed. This is especially
helpful with the recent change to the sshd host keys of openssh in the
initrd. In the old setup you did not have to provision host keys (and
you might not even have cared about them) but with the new setup you
must always provide host keys even if you do not care about them.

In my personal setup I have everything encrypted except that initrd. The
initrd is basically public knowledge as anyone (on the hosting provider)
will be able to read that key from the initrd.
---
 .../system/boot/loader/grub/install-grub.pl        | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index 59f5638044fe..72cc208b7c05 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -484,6 +484,13 @@ sub addEntry {
     }
 }
 
+# extraPrepareConfig could refer to @bootPath@, which we have to substitute
+$extraPrepareConfig =~ s/\@bootPath\@/$bootPath/g;
+
+# Run extraPrepareConfig in sh
+if ($extraPrepareConfig ne "") {
+  system((get("shell"), "-c", $extraPrepareConfig));
+}
 
 # Add default entries.
 $conf .= "$extraEntries\n" if $extraEntriesBeforeNixOS;
@@ -561,13 +568,6 @@ if ($grubVersion == 2) {
     }
 }
 
-# extraPrepareConfig could refer to @bootPath@, which we have to substitute
-$extraPrepareConfig =~ s/\@bootPath\@/$bootPath/g;
-
-# Run extraPrepareConfig in sh
-if ($extraPrepareConfig ne "") {
-  system((get("shell"), "-c", $extraPrepareConfig));
-}
 
 # write the GRUB config.
 my $confFile = $grubVersion == 1 ? "$bootPath/grub/menu.lst" : "$bootPath/grub/grub.cfg";
