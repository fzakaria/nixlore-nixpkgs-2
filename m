From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/make-derivation: move hostSuffix before the version
Date: Mon, 26 Apr 2021 18:19:28 +0000
Message-ID: <120762.rc620540690@nixpkgs.nixlore.dev>
In-Reply-To: <120762.patch.b0c26d2c4038@nixpkgs.nixlore.dev>
References: <120762@nixpkgs.nixlore.dev> <120762.patch.b0c26d2c4038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120762#discussion_r620540690
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -200,17 +200,24 @@ in rec {
>          // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
>            name =
>              let
> -              staticMarker = lib.optionalString stdenv.hostPlatform.isStatic "-static";
> -              name' = attrs.name or
> -                "${attrs.pname}${staticMarker}-${attrs.version}";
> +              # Describes the target platform of the derivation if cross compiling.

```suggestion
              # Indicate the host platform of the derivation if cross compiling.
```
I slightly prefer "indicate" because the config is to me more a name than description ---- there's a lot of info being left out.
