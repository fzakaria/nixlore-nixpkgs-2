From: "gcv" <gepardcv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kopia: fix broken permissions on Darwin
Date: Thu, 22 Oct 2020 07:36:44 +0000
Message-ID: <101331.patch.b5c933e6fe67@nixpkgs.nixlore.dev>
In-Reply-To: <101331@nixpkgs.nixlore.dev>
References: <101331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101331/commits/b5c933e6fe67aea9131a992fa459d79ea9d8b2d1
X-GitHub-Login: gcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the patched line, installation on Darwin fails with:
```mv: cannot move 'tmp-vendor' to 'vendor': Permission denied```
---
 pkgs/tools/backup/kopia/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/backup/kopia/default.nix b/pkgs/tools/backup/kopia/default.nix
index 056f523a2ca8..47d9dc1b3787 100644
--- a/pkgs/tools/backup/kopia/default.nix
+++ b/pkgs/tools/backup/kopia/default.nix
@@ -27,6 +27,7 @@ buildGoModule rec {
     # make 'vendor' writable
     cp -L -r vendor tmp-vendor
     rm -rf vendor
+    chmod -R u+w tmp-vendor
     mv tmp-vendor vendor
 
     # speakeasy hardcodes /bin/stty https://github.com/bgentry/speakeasy/issues/22
