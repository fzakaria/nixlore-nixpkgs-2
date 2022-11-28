From: "Gabriella Gonzalez" <gabriella@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 87/90] Document `interval` argument
Date: Mon, 28 Nov 2022 19:50:14 +0000
Message-ID: <203499.patch.b6c29e63eeaf@nixpkgs.nixlore.dev>
In-Reply-To: <203499@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499/commits/b6c29e63eeaf63b631ff636e8c0c936812ef1a34
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… as suggested by @cdepillabout
---
 pkgs/development/haskell-modules/lib/compose.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
index d5f115a6ef92..63de602d9faf 100644
--- a/pkgs/development/haskell-modules/lib/compose.nix
+++ b/pkgs/development/haskell-modules/lib/compose.nix
@@ -476,6 +476,9 @@ rec {
   # incremental build reuses the `dist` directory from the last full rebuild.
   #
   # This only works for packages that use `git` for their source.
+  #
+  # The `interval` argument is in seconds.  For example, if you wanted to do a
+  # full rebuild every day, you would specify `interval = 24 * 60 * 60;`.
   incremental = { interval }: pkg:
     let
       requiredNixVersion = "2.12.0pre20221128_32c182b";
