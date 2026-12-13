From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dehydrated: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:54:50 +0000
Message-ID: <602065.patch.314006470c43@nixpkgs.nixlore.dev>
In-Reply-To: <602065@nixpkgs.nixlore.dev>
References: <602065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602065/commits/314006470c438bf993e22377b93e7f1c3d6434a5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dehydrated/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/de/dehydrated/package.nix b/pkgs/by-name/de/dehydrated/package.nix
index 0313de24a7ff..0ac8617d5aa0 100644
--- a/pkgs/by-name/de/dehydrated/package.nix
+++ b/pkgs/by-name/de/dehydrated/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   coreutils,
   curl,
   diffutils,
@@ -24,11 +25,17 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-xDDYqP6oxJt0NPgHtHV1xQKUxVc8JQxWekXwxezggtE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
   ];
 
+  # Shebangs of dehydrated and the example hook
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     installManPage docs/man/dehydrated.1
 
