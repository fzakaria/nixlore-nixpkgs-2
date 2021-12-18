From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 16:53:32 +0000
Message-ID: <149532.rc771843911@nixpkgs.nixlore.dev>
In-Reply-To: <149532.patch.50954ad1c584@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.patch.50954ad1c584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771843911
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -99,13 +103,23 @@ in rec {
> [...]
> -      cp ${builtins.toFile "options.json" (builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix))} $dst/options.json
> +      ${
> +        if baseOptionsJSON == null
> +          then "cp $options $dst/options.json"
> +          else ''
> +            ${pkgs.python3Minimal}/bin/python ${./mergeJSON.py} \
> +              ${baseOptionsJSON} $options \
> +              >$dst/options.json

Nit, but IMHO the space makes it easier to read.

```suggestion
              > $dst/options.json
```
