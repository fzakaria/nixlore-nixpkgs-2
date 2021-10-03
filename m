From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS always imports all modules
Date: Sun, 03 Oct 2021 20:27:06 +0000
Message-ID: <137168.c933019922@nixpkgs.nixlore.dev>
In-Reply-To: <137168@nixpkgs.nixlore.dev>
References: <137168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137168#issuecomment-933019922
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It _is_ possible to do dynamic `imports` in a staged manner using submodules. However, I believe this to be a distraction because it is quite limiting and doesn't solve the problem completely, as we still have to process a list of all modules every time. Nonetheless, I'll include a proof of concept for completeness, and in case my assessment is wrong.

The significant limitation is that it is staged. The modules that are dynamically imported can not perform dynamic imports themselves. All the logic that could produce `imports` must reside at the root of the config tree, outside the `configuration` submodule in the proof of concept; a partitioned namespace apart from all the normal options.
~I am not convinced that this logic would amount to something different than building a closure of `imports`, just like `imports` already does by itself.~ This solution can provide a more predictable module ordering than using `imports` directly.

Proof of Concept: modules producing dynamic imports with a necessarily limited scope of writing
-----

`staged-imports.nix`
```nix
let
  coreModule =
    { lib, config, ... }:
    {
      options = {
        importList = lib.mkOption {
          type = lib.types.listOf lib.types.unspecified;
        };

        configuration = lib.mkOption {
          type = lib.types.submoduleWith { modules = [ initSystemModule ]; };
        };
      };

      config = {
        configuration = { ... }: {
          imports = config.importList;
        };
      };
    };

  serviceModule =
    { lib, config, ... }: {
      options = {
        foo.enable = lib.mkEnableOption "foo";
      };
      config = lib.mkIf config.foo.enable {
        importList = [ fooModule ];
      };
    };

  initSystemModule = { lib, ... }: {
    options = {
      services = lib.mkOption {
        type = lib.types.listOf lib.types.str;
      };
    };
  };

  fooModule = { ... }: {
    config = {
      services = [ "foo" ];
    };
  };

  # something like configuration.nix
  configurationModule = { ... }: {
    foo.enable = true;
  };

  lib = import ./lib;
in lib.evalModules { modules = [ coreModule serviceModule configurationModule ]; }
```
`terminal`
```console
$ nix repl staged-imports.nix
nix-repl> config.configuration.services
[ "foo" ]

```
