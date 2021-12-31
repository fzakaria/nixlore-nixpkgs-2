From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicorn: add patch for CVE-2021-44078
Date: Fri, 31 Dec 2021 22:13:24 +0000
Message-ID: <153003.patch.46050f5dd7d3@nixpkgs.nixlore.dev>
In-Reply-To: <153003@nixpkgs.nixlore.dev>
References: <153003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153003/commits/46050f5dd7d3211b3985a795bdcee50754317ee8
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/unicorn/1.0.2-CVE-2021-44078.patch  | 15 +++++++++++++++
 pkgs/development/libraries/unicorn/default.nix    |  2 ++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/libraries/unicorn/1.0.2-CVE-2021-44078.patch

diff --git a/pkgs/development/libraries/unicorn/1.0.2-CVE-2021-44078.patch b/pkgs/development/libraries/unicorn/1.0.2-CVE-2021-44078.patch
new file mode 100644
index 000000000000..03836cfc51d7
--- /dev/null
+++ b/pkgs/development/libraries/unicorn/1.0.2-CVE-2021-44078.patch
@@ -0,0 +1,15 @@
+Based on upstream https://github.com/unicorn-engine/unicorn/commit/c733bbada356b0373fa8aa72c044574bb855fd24.patch
+adapted by ris to apply to 1.0.2
+
+--- a/uc.c
++++ b/uc.c
+@@ -864,7 +864,8 @@ static bool split_region(struct uc_struct *uc, MemoryRegion *mr,
+         break;
+ 
+     QTAILQ_FOREACH(block, &uc->ram_list.blocks, next) {
+-        if (block->offset <= mr->addr && block->length >= (mr->end - mr->addr)) {
++        // block->offset is the offset within ram_addr_t, not GPA
++        if (block->mr->addr <= mr->addr && block->length >= (mr->end - mr->addr)) {
+             break;
+         }
+ 
diff --git a/pkgs/development/libraries/unicorn/default.nix b/pkgs/development/libraries/unicorn/default.nix
index 7f768d9631bb..c92688b9fd8a 100644
--- a/pkgs/development/libraries/unicorn/default.nix
+++ b/pkgs/development/libraries/unicorn/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
     sha256 = "0jgnyaq6ykpbg5hrwc0p3pargmr9hpzqfsj6ymp4k07pxnqal76j";
   };
 
+  patches = [ ./1.0.2-CVE-2021-44078.patch ];
+
   nativeBuildInputs = [ pkg-config cmake ];
 
   meta = with lib; {
