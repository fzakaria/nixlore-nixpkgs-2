From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lldb: Switch from llvmPackages_latest to llvmPackages
Date: Thu, 18 Mar 2021 11:15:11 +0000
Message-ID: <116736.patch.929fd6aaa70e@nixpkgs.nixlore.dev>
In-Reply-To: <116736@nixpkgs.nixlore.dev>
References: <116736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116736/commits/929fd6aaa70e9ab73404a37d7937d6da2087e41a
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this was ever supposed to use llvmPackages_latest.
Now it's consistent with the other LLVM attributes (lld, llvm, etc.).
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 867cd4c75ddd..96df71a46d10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10646,7 +10646,7 @@ in
   lld_10 = llvmPackages_10.lld;
   lld_11 = llvmPackages_11.lld;
 
-  lldb = llvmPackages_latest.lldb;
+  lldb = llvmPackages.lldb;
   lldb_5 = llvmPackages_5.lldb;
   lldb_6 = llvmPackages_6.lldb;
   lldb_7 = llvmPackages_7.lldb;
