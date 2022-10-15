From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] nixos/systemd-boot: fix entry match condition in remove_old_entries
Date: Sat, 15 Oct 2022 09:32:09 +0000
Message-ID: <196108.patch.437f73dd546e@nixpkgs.nixlore.dev>
In-Reply-To: <196108@nixpkgs.nixlore.dev>
References: <196108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196108/commits/437f73dd546e1cbaaa9de576608bdfa0281659e3
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this patch, the entry match condition always fails, causing all
entries being removed. The error is not noticed because later they are
re-generated.
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 09e5e88ee022..0ad967526ba5 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -185,9 +185,9 @@ def remove_old_entries(gens: List[SystemIdentifier]) -> None:
             if rex_profile.match(path):
                 prof = rex_profile.sub(r"\1", path)
             else:
-                prof = "system"
+                prof = None
             gen_number = int(rex_generation.sub(r"\1", path))
-            if not (prof, gen_number) in gens:
+            if not (prof, gen_number, None) in gens:
                 os.unlink(path)
         except ValueError:
             pass
