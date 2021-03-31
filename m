From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config.mathematical: add lasem to rpath
Date: Wed, 31 Mar 2021 01:21:45 +0000
Message-ID: <118110.rc604531457@nixpkgs.nixlore.dev>
In-Reply-To: <118110.patch.b81f7f91fa6b@nixpkgs.nixlore.dev>
References: <118110@nixpkgs.nixlore.dev> <118110.patch.b81f7f91fa6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118110#discussion_r604531457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -356,11 +356,17 @@ in
> [...]
>  
> -    # For some reason 'mathematical.so' is missing cairo and glib in its RPATH, add them explicitly here
> +    # For some reason 'mathematical.so' is missing cairo, glib, and
> +    # lasem in its RPATH, add them explicitly here
>      postFixup = lib.optionalString stdenv.isLinux ''
>        soPath="$out/${ruby.gemPath}/gems/mathematical-${attrs.version}/lib/mathematical/mathematical.so"
> +      rpath="$(${patchelf}/bin/patchelf --print-rpath "$soPath")"
>        ${patchelf}/bin/patchelf \

```suggestion
```
