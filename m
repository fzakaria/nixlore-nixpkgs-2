From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csharp: 1.23.16 -> 1.25.0
Date: Fri, 29 Jul 2022 14:30:52 +0000
Message-ID: <183385.rc933333445@nixpkgs.nixlore.dev>
In-Reply-To: <183385.patch.96b6d213cc26@nixpkgs.nixlore.dev>
References: <183385@nixpkgs.nixlore.dev> <183385.patch.96b6d213cc26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183385#discussion_r933333445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools-csharp/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools-csharp/default.nix
> @@ -78,23 +87,11 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
> -      fi
> -    }
> -
>      patchelf_add_icu_as_needed() {
>        declare elf="''${1?}"
>        declare icu_major_v="${
> -        with builtins; head (splitVersion (parseDrvName icu.name).version)}"
> +      with builtins; head (splitVersion (parseDrvName icu.name).version)

```suggestion
      lib.head (lib.splitVersion (lib.parseDrvName icu.name).version)
```
