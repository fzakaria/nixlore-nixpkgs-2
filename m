From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] simple-binary-encoding: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:27:08 +0000
Message-ID: <602002.patch.36454a6ba78b@nixpkgs.nixlore.dev>
In-Reply-To: <602002@nixpkgs.nixlore.dev>
References: <602002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602002/commits/36454a6ba78b0a97fc2a8a3217b10aa23d5c6bcb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simple-binary-encoding/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/simple-binary-encoding/package.nix b/pkgs/by-name/si/simple-binary-encoding/package.nix
index e0b45e92a2c1..2175e3f899aa 100644
--- a/pkgs/by-name/si/simple-binary-encoding/package.nix
+++ b/pkgs/by-name/si/simple-binary-encoding/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
   gradleBuildTask = "build";
   enableParallelBuilding = false;
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
   enableParallelChecking = false;
   gradleCheckTask = "runJavaExamples";
