From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: option to determine SOURCE_DATE_EPOCH in fetchers
Date: Mon, 25 Sep 2023 16:50:32 +0000
Message-ID: <256270.rc1336156905@nixpkgs.nixlore.dev>
In-Reply-To: <256270.patch.1d9354d555e7@nixpkgs.nixlore.dev>
References: <256270@nixpkgs.nixlore.dev> <256270.patch.1d9354d555e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256270#discussion_r1336156905
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -67,11 +70,15 @@ fetchurl ({
> [...]
>      '' else ''
>        mv "$unpackDir" "$out"
> -    '') + ''
> +    '') + (if keepSourceDate then ''
> +      stat -c '%Y' "$out" > SOURCE_DATE_EPOCH
> +      mkdir -p $out/nix-support
> +      mv SOURCE_DATE_EPOCH $out/nix-support
> +    '' else "") + ''

```suggestion
    '') + (lib.optionalString keepSourceDate ''
      stat -c '%Y' "$out" > SOURCE_DATE_EPOCH
      mkdir -p $out/nix-support
      mv SOURCE_DATE_EPOCH $out/nix-support
    '') + ''
```
