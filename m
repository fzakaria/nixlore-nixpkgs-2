From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nest-cli: enable structuredAttrs
Date: Sun, 13 Dec 2026 10:18:05 +0000
Message-ID: <601776.patch.4e80ff40fee7@nixpkgs.nixlore.dev>
In-Reply-To: <601776@nixpkgs.nixlore.dev>
References: <601776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601776/commits/4e80ff40fee71723b13a771491e435fda9df70c4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nest-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/nest-cli/package.nix b/pkgs/by-name/ne/nest-cli/package.nix
index 64ab45832f74..ef6c1e78d2bc 100644
--- a/pkgs/by-name/ne/nest-cli/package.nix
+++ b/pkgs/by-name/ne/nest-cli/package.nix
@@ -29,6 +29,7 @@ buildNpmPackage (finalAttrs: {
     python3
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ clang_20 ]; # clang_21 breaks gyp builds
+  __structuredAttrs = true;
 
   meta = {
     changelog = "https://github.com/nestjs/nest-cli/releases/tag/${finalAttrs.version}";
