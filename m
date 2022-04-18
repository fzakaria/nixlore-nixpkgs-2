From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nscd: fix manual build
Date: Mon, 18 Apr 2022 12:48:40 +0000
Message-ID: <169196.patch.a6984c27a696@nixpkgs.nixlore.dev>
In-Reply-To: <169196@nixpkgs.nixlore.dev>
References: <169196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169196/commits/a6984c27a696e8ffa20650590ca244c6d87599b3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/nscd.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
index c9f2a60a31df..0caebc8ce90a 100644
--- a/nixos/modules/services/system/nscd.nix
+++ b/nixos/modules/services/system/nscd.nix
@@ -38,6 +38,11 @@ in
         default = if pkgs.stdenv.hostPlatform.libc == "glibc"
           then pkgs.stdenv.cc.libc.bin
           else pkgs.glibc.bin;
+        defaultText = literalExample ''
+          if pkgs.stdenv.hostPlatform.libc == "glibc"
+            then pkgs.stdenv.cc.libc.bin
+            else pkgs.glibc.bin;
+        '';
         description = "package containing the nscd binary to be used by the service";
       };
 
