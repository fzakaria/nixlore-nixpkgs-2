From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] make-derivation.nix: Do expose `internals` when `__cleanAttrs`
Date: Sun, 19 Feb 2023 23:31:15 +0000
Message-ID: <217243.patch.ce3908327cfb@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/ce3908327cfb40918d419476724429ae66b6fd96
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Realistically, we'll want easier access than having to call a
function to extract these bits. Having to go through a function
means that the CLI becomes almost useless for troubleshooting,
and the same for tab completion in the repl.
---
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 92daad00f6fc..9a9b1150565d 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -612,7 +612,7 @@ lib.extendDerivation
         inherit outputName outputs;
         inherit (strict) drvPath;
         inherit (drvAttrs) name;
-        ${if __cleanAttrs then null else "drvAttrs"} = drvAttrs;
+        ${if __cleanAttrs then "internals" else "drvAttrs"} = drvAttrs;
         outPath = strict.${outputName};
       }
   );
