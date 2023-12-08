From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set a proper default value for `services.resolved.fallbackDns`
Date: Fri, 08 Dec 2023 15:39:58 +0000
Message-ID: <114114.c1847401906@nixpkgs.nixlore.dev>
In-Reply-To: <114114@nixpkgs.nixlore.dev>
References: <114114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114114#issuecomment-1847401906
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that overriding default values is indeed possible using a single `foo=` statement with no value. In fact this *would* be supported by the NixOS module if it weren't for the default being injected on an empty list.

This would be a breaking change for a select few I assume, but [rewriting the type of `services.resolved.fallbackDns`](https://github.com/NixOS/nixpkgs/blob/0f4ffcbfdd2073033a685dd0547614f4aced53f1/nixos/modules/system/boot/resolved.nix#L28) to be `types.nullOr (types.listOf types.str)` and [setting the default value](https://github.com/NixOS/nixpkgs/blob/0f4ffcbfdd2073033a685dd0547614f4aced53f1/nixos/modules/system/boot/resolved.nix#L26) to `null` and [changing the `optionalString` logic](https://github.com/NixOS/nixpkgs/blob/0f4ffcbfdd2073033a685dd0547614f4aced53f1/nixos/modules/system/boot/resolved.nix#L137-L138) to be `!= null` then providing `[]` as a value (from a user perspective) would set the config value to `FallbackDNS=` which would override the upstream behaviour to use *no* fallback servers.

As a stopgap measure you can use this in your config, but being able to use this without extraConfig would be nice considering there is an actual option for this kind of thing.

```nix
services.resolved.extraConfig =
''
  FallbackDNS=
'';
```

*Edit*: gonna send a pull request
