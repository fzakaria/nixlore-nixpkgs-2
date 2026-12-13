From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dirb: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:30:31 +0000
Message-ID: <602054.patch.5afcec951f2d@nixpkgs.nixlore.dev>
In-Reply-To: <602054@nixpkgs.nixlore.dev>
References: <602054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602054/commits/5afcec951f2dcfa2fb7baf8dd4f85fceaf9a1dea
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dirb/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/di/dirb/package.nix b/pkgs/by-name/di/dirb/package.nix
index 7b8eed782016..2a16a195b309 100644
--- a/pkgs/by-name/di/dirb/package.nix
+++ b/pkgs/by-name/di/dirb/package.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0b7wc2gvgnyp54rxf1n9arn6ymrvdb633v6b3ah138hw4gg8lx7k";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ curl ];
 
@@ -30,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     sed -i "s#/usr#$out#" src/dirb.c
+    substituteInPlace configure.ac \
+      --replace-fail 'curl-config --' '${lib.getExe' (lib.getDev curl) "curl-config"} --'
   '';
 
   # Workaround build failure on -fno-common toolchains like upstream
