From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Mon, 15 May 2023 09:50:01 +0000
Message-ID: <231940.rc1193601709@nixpkgs.nixlore.dev>
In-Reply-To: <231940.patch.4f51d81b0aa4@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.patch.4f51d81b0aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1193601709
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -189,6 +189,13 @@ The following attributes can be passed in [`config`](#chap-packageconfig).
> [...]
>  
> +## Calling Nixpkgs from the Module System {#sec-invoke-nixpkgs-by-module}
> +
> +For [module system](#module-system) application authors, Nixpkgs provides a reusable module for the purpose of invoking Nixpkgs. Most users should not have to be aware of this. The documentation for its options is meant to be re-exposed in the application's documentation and is therefore not repeated here.
> +
> +The flake attribute for this module is `.modules.generic.nixpkgs`.
> +
> +Non-flake applications may import the implementation file [`"${nixpkgs}/pkgs/top-level/module/module.nix"`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/module/module.nix).

```suggestion
Applications can import the implementation file [`"${nixpkgs}/pkgs/top-level/module/module.nix"`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/module/module.nix).

The flake attribute (experimental) for this module is `.modules.generic.nixpkgs`.
```

I would oppose introducing the same "non-X" terminology as has proliferated for NixOS (calling everything outside NixOS a "non-NixOS" system as if NixOS was the only thing that existed). Also flakes should not be documented as if they were stable and the first thing to consider even thinking about.
