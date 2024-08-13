From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgweather: enable introspection on cross builds
Date: Tue, 13 Aug 2024 16:08:24 +0000
Message-ID: <251956.rc1715563552@nixpkgs.nixlore.dev>
In-Reply-To: <251956@nixpkgs.nixlore.dev>
References: <251956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251956#discussion_r1715563552
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgweather/default.nix b/pkgs/development/libraries/libgweather/default.nix
> @@ -16,7 +17,7 @@
>  , geocode-glib_2
>  , vala
>  , gnome
> -, withIntrospection ? stdenv.buildPlatform == stdenv.hostPlatform
> +, withIntrospection ? true

```suggestion
, withIntrospection ? lib.meta.availableOn stdenv.hostPlatform gobject-introspection && stdenv.hostPlatform.emulatorAvailable buildPackages
```
