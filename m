From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgweather: enable introspection on cross builds
Date: Mon, 28 Aug 2023 22:17:50 +0000
Message-ID: <251956.rc1308012606@nixpkgs.nixlore.dev>
In-Reply-To: <251956@nixpkgs.nixlore.dev>
References: <251956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251956#discussion_r1308012606
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgweather/default.nix b/pkgs/development/libraries/libgweather/default.nix
> @@ -16,7 +16,8 @@
>  , geocode-glib_2
>  , vala
>  , gnome
> -, withIntrospection ? stdenv.buildPlatform == stdenv.hostPlatform
> +# comments in build-aux/meson/gen_location_variants.py suggest that location de/serialization doesn't normalize for endianness
> +, withIntrospection ? stdenv.buildPlatform.isLittleEndian == stdenv.hostPlatform.isLittleEndian

Should be like this

```nix
, buildPackages
, withIntrospection ? stdenv.hostPlatform.emulatorAvailable buildPackages ...
```
