From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: extendMkDerivationArgs: support mkDerivation (_: ...) from #119942
Date: Thu, 04 Aug 2022 00:14:31 +0000
Message-ID: <185077.patch.bb4d7a16c4df@nixpkgs.nixlore.dev>
In-Reply-To: <185077@nixpkgs.nixlore.dev>
References: <185077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185077/commits/bb4d7a16c4dfe7eaca64709cbf4346d9504b9d63
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 3e11f7c6c418..e83e5a24972b 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -21,7 +21,10 @@ let
 
   # Wrap the original `mkDerivation` providing extra args to it.
   extendMkDerivationArgs = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
-    (mkDerivationSuper args).overrideAttrs f);
+    let args' = if builtins.isFunction args
+       then (rec { final = (args final) // f (args final); }).final
+       else (args // (f args)); in
+    (mkDerivationSuper args').overrideAttrs f);
 
   # Wrap the original `mkDerivation` transforming the result.
   overrideMkDerivationResult = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
