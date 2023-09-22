From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-rust-crate: add stripExclude for .rlib
Date: Fri, 22 Sep 2023 18:17:18 +0000
Message-ID: <255900.rc1334694733@nixpkgs.nixlore.dev>
In-Reply-To: <255900.patch.352ff3f22631@nixpkgs.nixlore.dev>
References: <255900@nixpkgs.nixlore.dev> <255900.patch.352ff3f22631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255900#discussion_r1334694733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
> @@ -353,6 +353,10 @@ crate_: lib.makeOverridable
>            extraRustcOpts buildTests codegenUnits;
>        };
>        dontStrip = !release;
> +
> +      # We need to preserve metadata in .rlib, which might get stripped on macOS. See #218712

```suggestion
      # We need to preserve metadata in .rlib, which might get stripped on macOS. See https://github.com/NixOS/nixpkgs/issues/218712
```
