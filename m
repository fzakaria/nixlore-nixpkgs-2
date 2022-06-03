From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Fri, 03 Jun 2022 16:23:12 +0000
Message-ID: <173568.c1146150498@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1146150498
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the module system does check `listOf`'s fully, and that's the way in which `listOf` is intended to be used. So if you want meta to be fully checked you should make it use `mergeDefinitions`.

Oh, for some reason I was convinced this doesn't error currently, but it does (on recent nixos-unstable and the commit this PR is based on)
```nix
((import ./lib).evalModules {
  modules = [
    ({ lib, ... }: {
 
      options.foo = lib.mkOption {
        type = lib.types.listOf lib.types.str;
      };
 
      config.foo = [
        (lib.mkIf true 123)
        # or: 123
      ];
    })
  ];
}).config
```
```
error: A definition for option `foo.[definition 1-entry 1]' is not of type `string'. Definition values:
       - In `<unknown-file>': 123
```
So unless I am missing something very obvious I don't see why this PR got this far at all?
