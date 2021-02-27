From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: open temporary file in binary mode to avoid ecoding issues
Date: Sat, 27 Feb 2021 18:49:23 +0000
Message-ID: <114582.patch.853892e9642f@nixpkgs.nixlore.dev>
In-Reply-To: <114582@nixpkgs.nixlore.dev>
References: <114582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114582/commits/853892e9642f369afdb51614ad5442bf4c46d12a
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 6bee900c6830..99b0f72391fc 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -105,7 +105,7 @@ def write_entry(profile, generation, machine_id):
 
     with open("%s/kernel-params" % (generation_dir)) as params_file:
         kernel_params = kernel_params + params_file.read()
-    with open(tmp_path, 'w') as f:
+    with open(tmp_path, 'wb') as f:
         f.write(BOOT_ENTRY.format(profile=" [" + profile + "]" if profile else "",
                     generation=generation,
                     kernel=kernel,
