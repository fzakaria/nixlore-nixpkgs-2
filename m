From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_zen: actually enable patchset
Date: Sun, 01 Aug 2021 13:32:48 +0000
Message-ID: <132314.patch.c0e25740a583@nixpkgs.nixlore.dev>
In-Reply-To: <132314@nixpkgs.nixlore.dev>
References: <132314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132314/commits/c0e25740a583ab87980c3583029275d9e4e85090
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 604d0dd0d68daf696a9ba5494b63500e9db36874)
---
 pkgs/os-specific/linux/kernel/linux-zen.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/linux-zen.nix b/pkgs/os-specific/linux/kernel/linux-zen.nix
index 7cbeedda7265..2b91a259232b 100644
--- a/pkgs/os-specific/linux/kernel/linux-zen.nix
+++ b/pkgs/os-specific/linux/kernel/linux-zen.nix
@@ -17,6 +17,10 @@ buildLinux (args // {
     sha256 = "sha256-ZvB5Ejt9MXP4QK5cj9CGQgFJIfDV03IW5xcknCxDui0=";
   };
 
+  structuredExtraConfig = with lib.kernel; {
+    ZEN_INTERACTIVE = yes;
+  };
+
   extraMeta = {
     branch = "5.13";
     maintainers = with lib.maintainers; [ atemu andresilva ];
