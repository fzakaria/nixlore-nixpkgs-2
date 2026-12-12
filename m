From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dino: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:08:59 +0000
Message-ID: <601516.patch.989ca4b42749@nixpkgs.nixlore.dev>
In-Reply-To: <601516@nixpkgs.nixlore.dev>
References: <601516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601516/commits/989ca4b4274932618efca8f90337d0ffabf945f1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dino/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/di/dino/package.nix b/pkgs/by-name/di/dino/package.nix
index 4f349dd13814..bfb6faffae8b 100644
--- a/pkgs/by-name/di/dino/package.nix
+++ b/pkgs/by-name/di/dino/package.nix
@@ -56,6 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     echo ${finalAttrs.version} > VERSION
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     vala
     meson
