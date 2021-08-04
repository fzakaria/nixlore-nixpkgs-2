From: "Cole Helbling" <cole.helbling@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd-boot: fix profile conditional
Date: Wed, 04 Aug 2021 17:42:24 +0000
Message-ID: <132688.patch.18d47995d802@nixpkgs.nixlore.dev>
In-Reply-To: <132688@nixpkgs.nixlore.dev>
References: <132688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132688/commits/18d47995d8027da951a06030ba0d9268c4cec221
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this change, the conditional would always be true for the system
profile because `prof` would contain `"system"`, whereas everywhere else that
considers the system profile uses `None`.
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py    | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 7134b4321630..cfedabc6d6a3 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -162,7 +162,8 @@ def remove_old_entries(gens: List[Tuple[Optional[str], int]]) -> None:
             else:
                 prof = "system"
             gen_number = int(rex_generation.sub(r"\1", path))
-            if not (prof, gen_number) in gens:
+            profile = prof if prof != "system" else None
+            if not (profile, gen_number) in gens:
                 os.unlink(path)
         except ValueError:
             pass
