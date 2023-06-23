From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kernel/common-config: fix DAMON version checks
Date: Fri, 23 Jun 2023 07:36:07 +0000
Message-ID: <239310.patch.42e2cee85f25@nixpkgs.nixlore.dev>
In-Reply-To: <239310@nixpkgs.nixlore.dev>
References: <239310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239310/commits/42e2cee85f25ee07738345666a4c65644c32abed
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index ff9f9079b15d..370e88096320 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -129,11 +129,11 @@ let
     memory = {
       DAMON = whenAtLeast "5.15" yes;
       DAMON_VADDR = whenAtLeast "5.15" yes;
-      DAMON_PADDR = whenAtLeast "5.15" yes;
-      DAMON_SYSFS = whenAtLeast "5.15" yes;
+      DAMON_PADDR = whenAtLeast "5.16" yes;
+      DAMON_SYSFS = whenAtLeast "5.18" yes;
       DAMON_DBGFS = whenAtLeast "5.15" yes;
-      DAMON_RECLAIM = whenAtLeast "5.15" yes;
-      DAMON_LRU_SORT = whenAtLeast "5.15" yes;
+      DAMON_RECLAIM = whenAtLeast "5.16" yes;
+      DAMON_LRU_SORT = whenAtLeast "6.0" yes;
     };
 
     memtest = {
