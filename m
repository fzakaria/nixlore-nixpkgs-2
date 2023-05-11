From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 11 May 2023 09:47:15 +0000
Message-ID: <197547.c1543684695@nixpkgs.nixlore.dev>
In-Reply-To: <197547@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#issuecomment-1543684695
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> External use of `lib.modules.pushDownProperties` is deprecated. If your use case isn't covered by non-deprecated functions, we'd like to know more and perhaps support your use case well, instead of providing access to these low level functions.

@roberth as far as i can tell, my use case isn't covered by non-deprecated functions. as you expected, external uses of these are a bit gnarly, but i'll try here to condense my justification for its use.

`config = mkMerge <list>` at module scope often causes infinite recursion, e.g. when the items in `<list>` are computed attrsets: a well-known issue but with AFAIK no widely agreed upon solution. code like this barfs:
```nix
{ config, ... }:
{
  options.my.option = mkOption {
    type = types.listOf types.string;
  };
  
  config = mkMerge (map generateMoreConfig config.my.option);
  # ^ ERROR: `config.*` depends on `config.my.option` => infinite recursion
}
```
assume `generateMoreConfig` produces an attrset with `assertions` and `users`. the simple fix is:
```nix
  config = let
    genAssertions = conf: (generateMoreConfig conf).assertions;
    genUsers = conf: (generateMoreConfig conf).users;
  in {
    assertions = mkMerge (map genAssertions config.my.option);
    users = mkMerge (map genUsers config.my.option);
  };
```
however, this **fails** if `generateMoreConfig` includes any `lib.mkIf` at the toplevel, e.g.
```nix
generateMoreConfig = value: lib.mkIf value != "root" {
  assertions = ...; users = ...;
};
```
hence, any more robust equivalent to module-scope `mkMerge` has to "push down" that outer `lib.mkIf`:
```nix
generateMoreConfig = value: {
  assertions = lib.mkIf value != "root" ...;
  users = lib.mkIf value != "root" ...;
};
```
but you don't want to manually push these down. ideally one could take the original, clean-but-unsupported code:
```nix
config = mkMerge (map generateMoreConfig config.my.option);
```
and defeat the infinite recursion by constraining the attrnames at the outer layer -- _without_ contorting the logic everywhere below that:
```nix
config = let
  mergeEachAttr (map generateMoreConfig config.my.option);
in {
  assertions = mergeEachAttr.assertions;
  users = mergeEachAttr.users;
};
```
hence, this `mergeEachAttr` function has to use `lib.pushDownProperties`. in case anyone wants to dive deeper, my concrete use:
- helper definition: [mkTypedMerge](https://git.uninsane.org/colin/nix-files/src/commit/ada8b756707f1a72441a9d7afefdc6bd38bb55d2/modules/lib/merge.nix#L13)
- [where it's used](https://git.uninsane.org/colin/nix-files/src/commit/ada8b756707f1a72441a9d7afefdc6bd38bb55d2/modules/fs/default.nix#L358)
