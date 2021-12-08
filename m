From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage cannot cross-compile anymore
Date: Wed, 08 Dec 2021 11:09:13 +0000
Message-ID: <149593.c988717228@nixpkgs.nixlore.dev>
In-Reply-To: <149593@nixpkgs.nixlore.dev>
References: <149593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149593#issuecomment-988717228
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:
```
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -119,7 +119,6 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoLock" ]) // lib.o
 
   nativeBuildInputs = nativeBuildInputs ++ [
     cacert
-    git
     cargoBuildHook
     cargoCheckHook
     cargoInstallHook
```
