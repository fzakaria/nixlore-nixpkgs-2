From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elinks: bump to newest version, thereby making it usable again
Date: Wed, 17 Jun 2020 09:10:53 +0000
Message-ID: <90593.rc441399650@nixpkgs.nixlore.dev>
In-Reply-To: <90593.rc440774080@nixpkgs.nixlore.dev>
References: <90593@nixpkgs.nixlore.dev> <90593.rc440774080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90593#discussion_r441399650
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/elinks/default.nix b/pkgs/applications/networking/browsers/elinks/default.nix
> @@ -36,18 +36,24 @@ stdenv.mkDerivation {
> [...]
>      ;
> +  
> +  preConfigure = ''
> +    patchShebangs ./autogen.sh
> +    ./autogen.sh
> +  '';
>  
>    meta = {

Oops, thank you, I added the maintainers field at the last moment and didn't notice that it wasn't in scope. I also tried `platforms.unix`, I cannot test on macOS, but Hydra can, let's see!
