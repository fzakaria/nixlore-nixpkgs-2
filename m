From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: default = {} for submodule not respected
Date: Wed, 10 Feb 2021 10:01:26 +0000
Message-ID: <112494.c776592991@nixpkgs.nixlore.dev>
In-Reply-To: <112494@nixpkgs.nixlore.dev>
References: <112494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112494#issuecomment-776592991
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the idea is that an option like this
```nix
foo = mkOption {
  description = "a foo extension for users";
  optional = true;
  type = submodule {/* ... */};
}
```
would cause the `foo` in `config` to be missing entirely instead of being defined as an error call, it's not quite the same as what you described in Expected behavior. It'd be
```
$ nix repl -E 'import <nixpkgs/nixos> { configuration = ./config.nix; }'
nix-repl> config.users.users.extended
{ /* ...; */ foo = { bar = "baz"; } }
nix-repl> config.users.users.vanilla
{ /* ...; */ }
```
I hope that's acceptable.

Another idea is to add @lheckemann's `lib.unset` idea, which would belong to the family of `lib.mkBefore`, `lib.mkDefault` etc. In that case, it'd be
```
foo = mkOption {
  description = "a foo extension for users";
  default = lib.unset;
  type = submodule {/* ... */};
}
```
https://github.com/NixOS/rfcs/pull/42#issuecomment-703006619

I believe it'd behave the same for this use case, but perhaps it's a more general solution? I don't know if it makes sense to use it in other places. I suspect usually `mkIf false` fulfills its role.
