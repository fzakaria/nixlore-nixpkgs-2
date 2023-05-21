From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable Rust (rust-for-linux) in kernel builds (pkgs.linuxKernel.manualConfig)
Date: Sun, 21 May 2023 15:05:39 +0000
Message-ID: <232861.rc1199782722@nixpkgs.nixlore.dev>
In-Reply-To: <232861.patch.575a6908b99d@nixpkgs.nixlore.dev>
References: <232861@nixpkgs.nixlore.dev> <232861.patch.575a6908b99d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861#discussion_r1199782722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -50,6 +50,11 @@ in lib.makeOverridable ({
>    allowImportFromDerivation ? false,
>    # ignored
>    features ? null, lib ? lib_, stdenv ? stdenv_,
> +
> +  # Additional build dependencies. For example, "rustc" and "rust-bindgen" are
> +  # required to be present in very specific versions for Linux's early Rust
> +  # support. Hence, it is handy to optionally pass such deps.
> +  extra-build-dependencies ? []

```suggestion
  # Additional native build dependencies.
  # For example, "rustc" and "rust-bindgen" are required to be present in very specific versions for Linux's early Rust support.
  extraNativeBuildInputs ? []
```
