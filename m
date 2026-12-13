From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] networkaudiod: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:12:01 +0000
Message-ID: <601773.patch.1fe29576b0a9@nixpkgs.nixlore.dev>
In-Reply-To: <601773@nixpkgs.nixlore.dev>
References: <601773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601773/commits/1fe29576b0a92dd6923a9e63535645f66215b2be
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkaudiod/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/networkaudiod/package.nix b/pkgs/by-name/ne/networkaudiod/package.nix
index 731f8e23db57..bca01d5e883f 100644
--- a/pkgs/by-name/ne/networkaudiod/package.nix
+++ b/pkgs/by-name/ne/networkaudiod/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation rec {
     alsa-lib
     (lib.getLib stdenv.cc.cc)
   ];
+  strictDeps = true;
+  __structuredAttrs = true;
 
   dontConfigure = true;
   dontBuild = true;
