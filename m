From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: support strings with absolute paths in `disabledModules`
Date: Tue, 30 Aug 2022 19:34:37 +0000
Message-ID: <188289.rc958858186@nixpkgs.nixlore.dev>
In-Reply-To: <188289.patch.e2cc36197053@nixpkgs.nixlore.dev>
References: <188289@nixpkgs.nixlore.dev> <188289.patch.e2cc36197053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188289#discussion_r958858186
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -208,8 +208,8 @@ checkConfigOutput the-file.nix config.submodule.internalFiles.0 ./submoduleFiles
>  # Check that disabledModules works recursively and correctly
>  checkConfigOutput '^true$' config.enable ./disable-recursive/main.nix
>  checkConfigOutput '^true$' config.enable ./disable-recursive/{main.nix,disable-foo.nix}
> -checkConfigOutput '^true$' config.enable ./disable-recursive/{main.nix,disable-bar.nix}
> -checkConfigError 'The option .* does not exist. Definition values:\n\s*- In .*: true' config.enable ./disable-recursive/{main.nix,disable-foo.nix,disable-bar.nix}
> +checkConfigOutput '^true$' config.enable ./disable-recursive/{main.nix,disable-bar-via-stringpath.nix}
> +checkConfigError 'The option .* does not exist. Definition values:\n\s*- In .*: true' config.enable ./disable-recursive/{main.nix,disable-foo.nix,disable-bar-via-stringpath.nix}

This is not the right place to test this. Instead I suggest adding a test like this after line 132:

```
checkConfigOutput '^false$' "$@" ./v
```

and creating the file `modules/disable-string-define-enable.nix`:
```nix
{ lib, ... }:

{
  disabledModules = [ (toString ./define-enable.nix) ];
}
```
