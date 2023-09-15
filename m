From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nickel,nls}: 1.1.1 -> 1.2.1
Date: Fri, 15 Sep 2023 11:45:09 +0000
Message-ID: <255266.rc1327176607@nixpkgs.nixlore.dev>
In-Reply-To: <255266.rc1327135413@nixpkgs.nixlore.dev>
References: <255266@nixpkgs.nixlore.dev> <255266.rc1327135413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255266#discussion_r1327176607
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nickel/default.nix b/pkgs/development/interpreters/nickel/default.nix
> @@ -8,26 +8,33 @@
> [...]
>      rev = "refs/tags/${version}";
> -    hash = "sha256-bG0vNfKQpFQHDBfokvTpfXgVmKg6u/BcIz139pLwwsE=";
> +    hash = "sha256-iHHZ2CXle8edJoJDIOMrUNucTdhyNZpSKfAPUmnt6eI=";
>    };
>  
> -  cargoHash = "sha256-qPKAozFXv94wgY99ugjsSuaN92SXZGgZwI2+7UlerHQ=";
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

When using `cargoHash` it'll use the `Cargo.lock` found in `src`. Was there a reason you replaced that with a local copy of `Cargo.lock`? Usually it's only needed when `Cargo.lock` is missing from the source or if it's broken/incompatible for some reason.
