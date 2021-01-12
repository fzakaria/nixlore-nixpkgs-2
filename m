From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] copy-modules-closure: fix warning
Date: Tue, 12 Jan 2021 09:19:18 +0000
Message-ID: <109094.patch.887a06fadb37@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094/commits/887a06fadb37e1b4dfe318061a69d5e8c4f7b702
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/copy-modules-closure/main.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/kernel/copy-modules-closure/main.rs b/pkgs/build-support/kernel/copy-modules-closure/main.rs
index a70732a02355..05d5f4310f67 100644
--- a/pkgs/build-support/kernel/copy-modules-closure/main.rs
+++ b/pkgs/build-support/kernel/copy-modules-closure/main.rs
@@ -59,7 +59,7 @@ fn main() {
             // (which it doesn't actually use...).  Get rid of them to prevent
             // the whole kernel from being included in the initrd.
             nuke_refs(&target);
-            writeln!(insmod_list,"{}",target.display());
+            writeln!(insmod_list,"{}",target.display()).unwrap();
         }
         copy_firmware(&kernel,allow_missing,&firmware_dir,&out_dir,&module);
     }
