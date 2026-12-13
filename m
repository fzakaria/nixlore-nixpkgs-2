From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] samblaster: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:05:57 +0000
Message-ID: <601769.patch.3c388a03a6bb@nixpkgs.nixlore.dev>
In-Reply-To: <601769@nixpkgs.nixlore.dev>
References: <601769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601769/commits/3c388a03a6bb80fbb46a42d7c03aa808483884c4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samblaster/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sa/samblaster/package.nix b/pkgs/by-name/sa/samblaster/package.nix
index 0e3c46696b6f..aea168aecaea 100644
--- a/pkgs/by-name/sa/samblaster/package.nix
+++ b/pkgs/by-name/sa/samblaster/package.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "v.${finalAttrs.version}";
     sha256 = "0g24fq5hplnfgqkh3xqpg3lgx3wmxwnh9c7m6yw7pbi40lmgl1jv";
   };
+  strictDeps = true;
+  __structuredAttrs = true;
 
   makeFlags = [ "CPP=${stdenv.cc.targetPrefix}c++" ];
 
