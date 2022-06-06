From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: 4.5.4 -> 4.6.0, add aarch64 support
Date: Mon, 06 Jun 2022 03:00:26 +0000
Message-ID: <176476.rc889790386@nixpkgs.nixlore.dev>
In-Reply-To: <176476.patch.b5ad148a637e@nixpkgs.nixlore.dev>
References: <176476@nixpkgs.nixlore.dev> <176476.patch.b5ad148a637e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176476#discussion_r889790386
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/whalebird/default.nix b/pkgs/applications/misc/whalebird/default.nix
> @@ -22,7 +40,10 @@ stdenv.mkDerivation rec {
>    dontConfigure = true;
>  
>    unpackPhase = ''
> -    dpkg-deb -x ${src} ./
> +    mkdir -p ./opt
> +    tar -xf ${src} -C ./opt
> +    # remove the version/target suffix from the untar'd directory
> +    mv ./opt/Whalebird-* ./opt/Whalebird

Is there an issue if you just use `opt` instead of `./opt`?
