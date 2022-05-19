From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Thu, 19 May 2022 09:04:51 +0000
Message-ID: <173568.c1131437488@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1131437488
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This check indeed isn't done like this, because it's too strict. Here's an example of where it breaks:
```nix
((import ./lib).evalModules {
  modules = [
    ({ lib, ... }: {

      options.foo = lib.mkOption {
        type = lib.types.listOf lib.types.str;
      };

      config.foo = [
        (lib.mkIf true "test")
      ];
    })
  ];
}).config
```
Before this PR running `nix-instantiate --eval --strict` on this file gives
```
{ foo = [ "test" ]; }
```
But with this PR it fails:
```
error: A definition for option `foo' is not of type `list of strings'. Definition values:
       - In `<unknown-file>':
           [
             {
               _type = "if";
               condition = true;
               content = "test";
           ...
```
I'm a bit surprised that no test in `lib/tests/modules.sh` catches that. There should probably be one for this.
