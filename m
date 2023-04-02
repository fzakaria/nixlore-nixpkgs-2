From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {bintools,cc}-wrapper: don't fallback to version = null
Date: Sun, 02 Apr 2023 06:33:04 +0000
Message-ID: <216992.rc1155250585@nixpkgs.nixlore.dev>
In-Reply-To: <216992.patch.b0ee79f9fddd@nixpkgs.nixlore.dev>
References: <216992@nixpkgs.nixlore.dev> <216992.patch.b0ee79f9fddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216992#discussion_r1155250585
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -310,7 +311,10 @@ else let
>          lib.strings.sanitizeDerivationName (
>            if attrs ? name
>            then attrs.name + hostSuffix
> -          else "${attrs.pname}${staticMarker}${hostSuffix}-${attrs.version}"
> +          else
> +            # we cannot coherce null to a string below

```suggestion
            # we cannot coerce null to a string below
```
