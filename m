From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 04:48:16 +0000
Message-ID: <190129.rc965497410@nixpkgs.nixlore.dev>
In-Reply-To: <190129.r1100018010@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.r1100018010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965497410
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,280 @@
> [...]
> +      --replace '"libgssapi_krb5.so.2"' '"${pkgs.libkrb5}/lib/libgssapi_krb5.so.2"'
> +    substituteInPlace \
> +      src/runtime/src/libraries/Native/Unix/System.Globalization.Native/pal_icushim.c \
> +      --replace '"libicui18n.so"' '"${pkgs.icu}/lib/libicui18n.so"' \
> +      --replace '"libicuuc.so"' '"${pkgs.icu}/lib/libicuuc.so"' \
> +      --replace 'libicuucName[64]' 'libicuucName[256]' \
> +      --replace 'libicui18nName[64]' 'libicui18nName[256]'
> +  '';

I don't know if a source build fixes it but it'd be nice to fix the part where it sets the interpreter and rpath for compiled .NET binaries in the wrong way if you can
