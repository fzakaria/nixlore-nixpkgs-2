From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/generic: allowAliases should default to false if unset
Date: Sun, 07 Feb 2021 03:40:52 +0000
Message-ID: <112256.patch.7b78a6b4abf6@nixpkgs.nixlore.dev>
In-Reply-To: <112256@nixpkgs.nixlore.dev>
References: <112256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112256/commits/7b78a6b4abf6a347f7e8edd38a69795673738e0c
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly because config.allowAliases doesn't exist unless it's set.
---
 pkgs/stdenv/generic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 6203e8a87081..a971f204a47c 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -153,7 +153,7 @@ let
       }) mkDerivation;
 
       # Slated for deprecation in 21.11
-      lib = if config.allowAliases then builtins.trace
+      lib = if config.allowAliases or false then builtins.trace
         ( "Warning: `stdenv.lib` is deprecated and will be removed in the next release."
          + " Please use `pkgs.lib` instead."
          + " For more information see https://github.com/NixOS/nixpkgs/issues/108938")
