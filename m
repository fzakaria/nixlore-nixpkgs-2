From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] m4: build offline documentation
Date: Fri, 17 Jun 2022 11:54:53 +0000
Message-ID: <172225.rc900047324@nixpkgs.nixlore.dev>
In-Reply-To: <172225.patch.d2c0701f5017@nixpkgs.nixlore.dev>
References: <172225@nixpkgs.nixlore.dev> <172225.patch.d2c0701f5017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172225#discussion_r900047324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gnum4/default.nix b/pkgs/development/tools/misc/gnum4/default.nix
> @@ -22,6 +39,11 @@ stdenv.mkDerivation rec {
>    configureFlags = [ "--with-syscmd-shell=${stdenv.shell}" ]
>      ++ lib.optional stdenv.hostPlatform.isMinGW "CFLAGS=-fno-stack-protector";
>  
> +  postInstall = ''
> +    mkdir -p $doc/share/doc/m4-$version/html
> +    cp $documentation $doc/share/doc/m4-$version/html/index.html

```suggestion
    cp ${documentation} $doc/share/doc/m4-${version}/html/index.html
```
