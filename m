From: "Cole Helbling" <cole.helbling@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd-boot: fix undefined reference to `profile`
Date: Wed, 04 Aug 2021 17:42:25 +0000
Message-ID: <132688.patch.b4863190f277@nixpkgs.nixlore.dev>
In-Reply-To: <132688@nixpkgs.nixlore.dev>
References: <132688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132688/commits/b4863190f277cf68b2c77d4739460320e7cc87fd
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`profile` is undefined at this point; however it is part of the `gen` tuple, so
access it through that. A `None` is converted to the string `"system"` to align
with the conventions of the rest of the script: `None` profiles refer to the
system profile, whereas anything else is some other profile by the specified
name.
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index cfedabc6d6a3..176810ba9791 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -242,7 +242,7 @@ def main() -> None:
             if os.readlink(system_dir(*gen)) == args.default_config:
                 write_loader_conf(*gen)
         except OSError as e:
-            print("ignoring profile '{}' in the list of boot entries because of the following error:\n{}".format(profile, e), file=sys.stderr)
+            print("ignoring profile '{}' in the list of boot entries because of the following error:\n{}".format(gen[0] if gen[0] else "system", e), file=sys.stderr)
 
     memtest_entry_file = "@efiSysMountPoint@/loader/entries/memtest86.conf"
     if os.path.exists(memtest_entry_file):
