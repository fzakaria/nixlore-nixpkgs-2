From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: impossible to disable the `rename.nix` module
Date: Tue, 08 Aug 2023 04:37:12 +0000
Message-ID: <245265.c1668894708@nixpkgs.nixlore.dev>
In-Reply-To: <245265@nixpkgs.nixlore.dev>
References: <245265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245265#issuecomment-1668894708
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This turns out this is related to the documentation module, which does an entirely separate NixOS module system evaluation: https://github.com/NixOS/nixpkgs/blob/9640eb3970415aa4f4fce852afb79daae44876f2/nixos/modules/misc/documentation.nix#L37-L40

Compared to the main NixOS evaluation, this one in particular _doesn't_ include the users `configuration` by default, meaning the `disabledModules` is not applied, and the `rename.nix` file will be included.
And in that `rename.nix` you have this https://github.com/NixOS/nixpkgs/blob/9640eb3970415aa4f4fce852afb79daae44876f2/nixos/modules/rename.nix#L20

That function does two things:
- It declares the option `environment.checkConfigurationOptions`
- It forwards all its definitions (by accessing `options.environment.checkConfigurationOptions.definitions`) to the `_module.check` option

This all makes perfect sense and is reasonable.

The problem lies in this bit: https://github.com/NixOS/nixpkgs/blob/9640eb3970415aa4f4fce852afb79daae44876f2/nixos/modules/misc/documentation.nix#L44-L46

The documentation module _overrides_ the `options` argument for all modules to the options of the full evaluation, with the intent of giving access to all options. Except that in the full evaluation, the option `environment.checkConfigurationOptions` is removed! So the `mkAliasOptionModuleMD` now doesn't work anymore, because even though it _tries_ to declare the option and access the options definitions in its own module, the `options` in the argument is overridden to not include it.

This was tricky to figure out and I don't have any more time right now, but this should definitely be fixed in the documentation module somehow.

As a temporary workaround, you can also disable the module for the documentation build:
```nix
(import <nixpkgs/nixos> {
  configuration = {
    imports = [ <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix> ];
    disabledModules = [ "rename.nix" ];
    documentation.nixos.extraModules = [
      {
        disabledModules = [ "rename.nix" ];
      }
    ];
  };
}).config.system.build.toplevel
```
Or more heavy-handed, `documentation.nixos.includeAllModules = true` should also work.
