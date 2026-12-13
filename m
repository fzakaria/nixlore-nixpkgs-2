From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] oha: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:06:56 +0000
Message-ID: <601988.patch.91adc0e0f40b@nixpkgs.nixlore.dev>
In-Reply-To: <601988@nixpkgs.nixlore.dev>
References: <601988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601988/commits/91adc0e0f40b6736b99de5ad8a8dc1c7ffb21c64
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oha/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/oh/oha/package.nix b/pkgs/by-name/oh/oha/package.nix
index b22dccceb74b..c0317895608a 100644
--- a/pkgs/by-name/oh/oha/package.nix
+++ b/pkgs/by-name/oh/oha/package.nix
@@ -46,6 +46,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rust-jemalloc-sys
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   checkInputs = [ cacert ];
   nativeCheckInputs = [
     libredirect.hook
