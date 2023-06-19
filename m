From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Mon, 19 Jun 2023 08:36:07 +0000
Message-ID: <234615.rc1233715935@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227436606@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227436606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233715935
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +                    options = {
> +                      keyfiles = lib.mkOption {
> +                        type = with lib.types; listOf (oneOf [ path package ]);
> +                        default = [ ];
> +                        description = lib.mdDoc "A list of dconf keyfiles.";
> +                      };
> +                      settings = lib.mkOption {
> +                        type = lib.types.attrs;

Ah, yes. That is a good example of what I was thinking of. If we can always use the slash format, that is probably alright. It should probably be covered by tests, especially to make sure it interacts with locks as expected.

If you want another corner case:

```ShellSession
$ dconf write /foo true
$ dconf write /foo/bar false
$ dconf list / | rg foo
foo
foo/
$ dconf read /foo
true
$ dconf read /foo/bar 
false
$ dconf dump /
[/]
foo=true
…
[foo]
bar=false
…
$ dconf reset /foo
$ dconf reset /foo/bar
```

looks like `dconf2nix` just uses an empty directory so if that works that is probably fine:

```ShellSession
echo "[/]
foo=true
[foo]
bar=false" | nix run nixpkgs#dconf2nix
# Generated via dconf2nix: https://github.com/gvolpe/dconf2nix
{ lib, ... }:

with lib.hm.gvariant;

{
  dconf.settings = {
    "" = {
      foo = true;
    };

    "foo" = {
      bar = false;
    };

  };
}
```
