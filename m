From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wrk: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:57:53 +0000
Message-ID: <602067.patch.ebc69d993278@nixpkgs.nixlore.dev>
In-Reply-To: <602067@nixpkgs.nixlore.dev>
References: <602067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602067/commits/ebc69d9932789961e0d284f54559179cabd6114d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrk/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wr/wrk/package.nix b/pkgs/by-name/wr/wrk/package.nix
index f26256a540ba..54ef085d0dc4 100644
--- a/pkgs/by-name/wr/wrk/package.nix
+++ b/pkgs/by-name/wr/wrk/package.nix
@@ -18,6 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-nCfA444p7krXOB3qRtDKWxWj9tsrDZsGf03ThtE1dXM=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    luajit # Compiles src/wrk.lua to bytecode
+  ];
+
   buildInputs = [
     luajit
     openssl
