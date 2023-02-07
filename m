From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Tue, 07 Feb 2023 21:53:49 +0000
Message-ID: <202347.rc1099300318@nixpkgs.nixlore.dev>
In-Reply-To: <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1099300318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -49,20 +48,21 @@ in rec {
> [...]
> -        mv $out/include $out/include-Libsystem
>        ''}
>  
> +      cp -rL ${darwin.Libsystem}/include $out
> +      chmod -R u+w $out/include
> +      cp -rL ${darwin.ICU}/include*             $out/include
> +      cp -rL ${libiconv}/include/*       $out/include
> +      cp -rL ${gnugrep.pcre.dev}/include/*   $out/include

```suggestion
      cp -rL ${darwin.ICU}/include* $out/include
      cp -rL ${libiconv}/include/* $out/include
      cp -rL ${lib.getDev gnugrep.pcre}/include/* $out/include
```
