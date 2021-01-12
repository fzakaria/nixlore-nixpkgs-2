From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] copy-modules-closure: don't panic on missing firmware
Date: Tue, 12 Jan 2021 09:19:14 +0000
Message-ID: <109094.patch.9f94df07f1b7@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094/commits/9f94df07f1b711246aa9b9628fdefbf7cb700d0c
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/copy-modules-closure/main.rs | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/build-support/kernel/copy-modules-closure/main.rs b/pkgs/build-support/kernel/copy-modules-closure/main.rs
index 0d363e673350..9ff0dac1f7e5 100644
--- a/pkgs/build-support/kernel/copy-modules-closure/main.rs
+++ b/pkgs/build-support/kernel/copy-modules-closure/main.rs
@@ -168,9 +168,6 @@ fn copy_firmware(kernel : &KernelData,
                 &fw.to_string_lossy(),
                 &module.to_string_lossy()
                 );
-              if !allow_missing {
-                  panic!("{}","missing firmware");
-              }
               Ok(())
             };
             if let Err(err) = res {
