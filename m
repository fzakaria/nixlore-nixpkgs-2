From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Sun, 16 Jul 2023 22:32:20 +0000
Message-ID: <231940.rc1264756935@nixpkgs.nixlore.dev>
In-Reply-To: <231940.rc1264721011@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.rc1264721011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1264756935
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -191,6 +191,13 @@ list-id: configuration-variable-list
>  source: ../config-options.json
>  ```
>  
> +## Calling Nixpkgs from the Module System {#sec-invoke-nixpkgs-by-module}
> +
> +For [module system](#module-system) application authors, Nixpkgs provides a reusable module for the purpose of invoking Nixpkgs. Most users should not have to be aware of this. The documentation for its options is meant to be re-exposed in the application's documentation and is therefore not repeated here.

> * module system contributors (although larger if you consider `types.nix` beyond `submodule`, which we technically should)

This one is irrelevant. It's rare for the module system itself to need to change.

As for your diagram, it's not clear to me whether the System box refers to the module system or part of a module system application.

It's unfortunate the "system" is already part of the "module system" name. I think a system of modules would be a nice description of a module system application...

Perhaps a more interesting classification of domains is
 - **core modules**: set of modules that everything in a module system application depends on. Examples in NixOS:
    - everything in top-level
    - systemd perhaps
 - **integration modules**: modules that simplify the integration of a large number of things
    - services
    - programs
    - image formats perhaps (not sure about the status of these tbh. loading these as modules isn't always perfect)
 - **user modules**
    - a "user"'s configuration
    - any modules they wrote for their configuration
 - **module system**: mostly irrelevant; it's the air we breathe
    - `_module` options
    - a subset of `lib`
