From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] buildBunModules: linux hono has different sha
Date: Sun, 19 Mar 2023 08:41:24 +0000
Message-ID: <221981.patch.78215ece2efd@nixpkgs.nixlore.dev>
In-Reply-To: <221981@nixpkgs.nixlore.dev>
References: <221981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221981/commits/78215ece2efd3d4490af39b9719ae0395180d049
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/bun/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/test/bun/default.nix b/pkgs/test/bun/default.nix
index 7de700fd6fc4..cfda82028b77 100644
--- a/pkgs/test/bun/default.nix
+++ b/pkgs/test/bun/default.nix
@@ -1,7 +1,10 @@
-{ pkgs }:
+{ pkgs, stdenv }:
 pkgs.buildBunModules {
   pname = "bun-hono-example";
   version = "1.0.87";
-  vendorSha256 = "sha256-ne/9TOoH69/DAtbR0vzEMWy2yTc3F2mRJsOU7ANEGLs=";
+  vendorSha256 = if stdenv.isLinux then
+    "sha256-hXe7j4HED6+DqMzBepsnz5HPAQQU+RKaE5gxTkYvAOE="
+  else
+    "sha256-ne/9TOoH69/DAtbR0vzEMWy2yTc3F2mRJsOU7ANEGLs=";
   src = ./.;
 }
