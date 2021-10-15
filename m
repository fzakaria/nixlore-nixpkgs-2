From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foo2zjs: add hbpl1 printers support
Date: Fri, 15 Oct 2021 11:32:30 +0000
Message-ID: <139763.rc729741098@nixpkgs.nixlore.dev>
In-Reply-To: <139763.patch.8afdfa9896e2@nixpkgs.nixlore.dev>
References: <139763@nixpkgs.nixlore.dev> <139763.patch.8afdfa9896e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139763#discussion_r729741098
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/foo2zjs/default.nix b/pkgs/misc/drivers/foo2zjs/default.nix
> @@ -11,7 +11,14 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ foomatic-filters bc ghostscript systemd vim ];
>  
> -  patches = [ ./no-hardcode-fw.diff ];
> +  patches = [
> +    ./no-hardcode-fw.diff
> +    # Support HBPL1 printers https://www.dechifro.org/hbpl/
> +    ./hbpl1.patch

Maybe we should `fetchpatch` this from its homepage instead?
