From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: fix platform check
Date: Mon, 23 Oct 2023 20:04:42 +0000
Message-ID: <260068.c1775935594@nixpkgs.nixlore.dev>
In-Reply-To: <260068@nixpkgs.nixlore.dev>
References: <260068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260068#issuecomment-1775935594
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's only a issue inside the python set with its own hooks

They're spliced if you access the hooks directly, but the hook that's finding its way into `nativeBuildInputs` *is not* spliced:

```diff
diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index b75d429ef598..e2f8ad40f23f 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -114,7 +114,9 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg

   patchRegistryDeps = ./patch-registry-deps;

-  nativeBuildInputs = nativeBuildInputs ++ lib.optionals auditable [
+  nativeBuildInputs =
+    assert args.pname == "fd" && !(cargoSetupHook?__spliced) -> throw "it is not spliced";
+    nativeBuildInputs ++ lib.optionals auditable [
     (buildPackages.cargo-auditable-cargo-wrapper.override {
       inherit cargo cargo-auditable;
     })
```

```
$ nix-instantiate . -A pkgsMusl.__splicedPackages.fd
error: it is not spliced
```

`makeRustPlatform` is a scope, but it isn't using `makeScopeWithSplicing`.
