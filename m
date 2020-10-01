From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabnine: fix build
Date: Thu, 01 Oct 2020 18:42:51 +0000
Message-ID: <99310.rc498445536@nixpkgs.nixlore.dev>
In-Reply-To: <99310.rc498416768@nixpkgs.nixlore.dev>
References: <99310@nixpkgs.nixlore.dev> <99310.rc498416768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99310#discussion_r498445536
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
> @@ -13,22 +13,22 @@ in stdenv.mkDerivation rec {
> [...]
>    dontBuild = true;
>    dontUnpack = true;
>  
>    installPhase = ''
> -    chmod +x $src
>      mkdir -p $out/bin
> -    ln -s $src $out/bin/TabNine
> +    cp -r $src $out/bin/TabNine

$src is another store path, thus it's read-only.

The build fails to do `chmod`
