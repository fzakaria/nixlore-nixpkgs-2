From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: fix overrideAttrs
Date: Fri, 26 Aug 2022 17:01:17 +0000
Message-ID: <179392.rc956236473@nixpkgs.nixlore.dev>
In-Reply-To: <179392.patch.dd72c5b14267@nixpkgs.nixlore.dev>
References: <179392@nixpkgs.nixlore.dev> <179392.patch.dd72c5b14267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179392#discussion_r956236473
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -15,145 +15,149 @@
> [...]
> +        } // lib.optionalAttrs (finalAttrs ? cargoHash) {
> +          hash = finalAttrs.cargoHash;
> +        } // lib.optionalAttrs (finalAttrs ? cargoSha256) {
> +          sha256 = finalAttrs.cargoSha256;
> +        } // (args.depsExtraArgs or { }));
> +
> +    maybeSetStr = x: lib.optionalString (previousAttrs ? ${x}) previousAttrs.${x};
> +    maybeSetListFromPrevious = x: lib.optionals (previousAttrs ? ${x}) previousAttrs.${x};

is there a specific reason to use these instead of
```suggestion
    maybeSetStr = x: previousAttrs.${x} or "";
    maybeSetListFromPrevious = x: previousAttrs.${x} or [];
```
or inlining them outright? looks like it'd be equivalent and eval slightly faster
