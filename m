From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] roapi-http: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:06:55 +0000
Message-ID: <601988.patch.ccc3486822dc@nixpkgs.nixlore.dev>
In-Reply-To: <601988@nixpkgs.nixlore.dev>
References: <601988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601988/commits/ccc3486822dc538fd3c43136249f5b0e9bc06d6c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roapi-http/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ro/roapi-http/package.nix b/pkgs/by-name/ro/roapi-http/package.nix
index 068ec508eecd..4546d9af5512 100644
--- a/pkgs/by-name/ro/roapi-http/package.nix
+++ b/pkgs/by-name/ro/roapi-http/package.nix
@@ -29,6 +29,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # newer rustc releases than the code was written against
   env.RUSTFLAGS = "--cap-lints warn";
 
+  __darwinAllowLocalNetworking = true;
+
   checkFlags = [ "--skip=test_http2" ]; # this test tries `curl` and fails
 
   meta = {
