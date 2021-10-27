From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] coreboot-toolchain: Disable fetching of submodules
Date: Wed, 27 Oct 2021 23:47:58 +0000
Message-ID: <143248.patch.4e75ca5bae03@nixpkgs.nixlore.dev>
In-Reply-To: <143248@nixpkgs.nixlore.dev>
References: <143248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143248/commits/4e75ca5bae03449edc4915c8b78267976d719d6e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Submodules are not needed. Thus, disable fetching of the submodules.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/development/tools/misc/coreboot-toolchain/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index fc8277625a9d..5c64a4cc6dd6 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -11,6 +11,7 @@ stdenvNoCC.mkDerivation rec {
     url = "https://review.coreboot.org/coreboot";
     rev = version;
     sha256 = "00xr74yc0kj9rrqa1a8b7bih865qlp9i4zs67ysavkfrjrwwssxm";
+    fetchSubmodules = false;
   };
 
   nativeBuildInputs = [ bison curl git perl ];
