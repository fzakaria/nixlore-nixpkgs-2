From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config.mathematical: add lasem to rpath
Date: Wed, 31 Mar 2021 01:21:34 +0000
Message-ID: <118110.rc604531407@nixpkgs.nixlore.dev>
In-Reply-To: <118110.patch.b81f7f91fa6b@nixpkgs.nixlore.dev>
References: <118110@nixpkgs.nixlore.dev> <118110.patch.b81f7f91fa6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118110#discussion_r604531407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -356,11 +356,17 @@ in
> [...]
>        ${patchelf}/bin/patchelf \
> -        --set-rpath "${lib.makeLibraryPath [ glib cairo ]}:$(${patchelf}/bin/patchelf --print-rpath "$soPath")" \
> +        --set-rpath "${lib.makeLibraryPath [ lasem glib cairo ]}:$rpath" \
> +        "$soPath"
> +
> +      ${patchelf}/bin/patchelf \
> +        --replace-needed liblasem.so liblasem-0.4.so \
>          "$soPath"

```suggestion
      ${patchelf}/bin/patchelf --replace-needed liblasem.so liblasem-0.4.so "$soPath"
```
