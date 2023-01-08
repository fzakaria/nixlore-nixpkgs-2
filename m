From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "xidel: unpin to openssl_1_1"
Date: Sun, 08 Jan 2023 02:10:00 +0000
Message-ID: <209609.patch.092a78bb7f5e@nixpkgs.nixlore.dev>
In-Reply-To: <209609@nixpkgs.nixlore.dev>
References: <209609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209609/commits/092a78bb7f5e4dfae99197ca8c9d97164f4ce3eb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9f8d0107c6e56f3fd0d9cbdc46511482fe964a0f.

This change broke TLS support in xidel and as such the firefox update
script.

```
Error:
Internet Error: -4
when talking to: https://archive.mozilla.org/pub/firefox/releases/
```
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8d00d31611a..1d2827699754 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16576,7 +16576,9 @@ with pkgs;
 
   srelay = callPackage ../tools/networking/srelay { };
 
-  xidel = callPackage ../tools/text/xidel { };
+  xidel = callPackage ../tools/text/xidel {
+    openssl = openssl_1_1;
+  };
 
   asdf-vm = callPackage ../tools/misc/asdf-vm { };
 
