From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libaio: fixup static compilation
Date: Sat, 27 Feb 2021 21:31:07 +0000
Message-ID: <114598.patch.0a5e56aa039b@nixpkgs.nixlore.dev>
In-Reply-To: <114598@nixpkgs.nixlore.dev>
References: <114598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114598/commits/0a5e56aa039ba600f5a70c474fe4477105a1f777
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/os-specific/linux/libaio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/libaio/default.nix b/pkgs/os-specific/linux/libaio/default.nix
index 8cbc8466a916..046bba5dda0f 100644
--- a/pkgs/os-specific/linux/libaio/default.nix
+++ b/pkgs/os-specific/linux/libaio/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "prefix=${placeholder "out"}"
-  ];
+  ] ++ lib.optional stdenv.hostPlatform.isStatic "ENABLE_SHARED=0";
 
   hardeningDisable = lib.optional (stdenv.isi686) "stackprotector";
 
