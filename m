From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Sat, 14 Aug 2021 23:58:31 +0000
Message-ID: <133807.rc689006308@nixpkgs.nixlore.dev>
In-Reply-To: <133807.rc689004657@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev> <133807.rc689004657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#discussion_r689006308
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -48,13 +48,19 @@ rec {
> [...]
>          description = "YAML value";
>        };
> +      generate = name: value: pkgs.runCommandNoCC name {
> +        nativeBuildInputs = [ pkgs.yq ];
> +        value = builtins.toJSON value;
> +        passAsFile = [ "value" ];
> +      } ''
> +        yq --yaml-output '.' "$valuePath" > $out

The closures overlap though. I get

146499536 bytes for yq + remarshal
129094960 bytes for remarshal, so
17404576 bytes extra for adding yq or
~17 MB

That doesn't seem as bad.
I don't have a kvconv in my nixpkgs, so I can't determine the overlap.

`nix path-info` doesn't give you a total so I've used my `closure-size` script. You can feed it store paths as arguments.

```
#!/usr/bin/env bash
nix-store -qR "$@" \
  | ( t=0;
      while read D; do
         s=$(nix-store -q --size $D);
         printf "%10s %s\n" $s $D; t=$[t+s];
      done;
      printf "%10s %s\n" $t total;
    ) \
  | sort -n
```
