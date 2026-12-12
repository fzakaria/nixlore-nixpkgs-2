From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lsyncd: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:48:36 +0000
Message-ID: <601570.patch.8523705f3a8a@nixpkgs.nixlore.dev>
In-Reply-To: <601570@nixpkgs.nixlore.dev>
References: <601570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601570/commits/8523705f3a8a1cfda5fed0f84a7fdfc0a5720d29
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsyncd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ls/lsyncd/package.nix b/pkgs/by-name/ls/lsyncd/package.nix
index 90c0306b15f9..e203499fd8f1 100644
--- a/pkgs/by-name/ls/lsyncd/package.nix
+++ b/pkgs/by-name/ls/lsyncd/package.nix
@@ -45,8 +45,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontUseCmakeBuildDir = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
+    lua5_2_compat # luac
     pkg-config
   ];
 
