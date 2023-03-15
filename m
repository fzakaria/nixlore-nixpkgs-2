From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Wed, 15 Mar 2023 10:07:13 +0000
Message-ID: <221229.rc1136812820@nixpkgs.nixlore.dev>
In-Reply-To: <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1136812820
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,197 +1,397 @@
> [...]
> +    set -x
> +    mkdir dist
> +    mv out/wheels/* dist
> +    export PYTHONPATH=$PYTHONPATH:${python39.pkgs.protobuf}/lib/python3.9/site-packages
> +  '';
> 
> -  preFixup = ''
> -    makeWrapperArgs+=(

I'll re-add this so we aren't double-wrapping before going out of draft.

I'll also add in `lame` and `mpv`, I'm pretty sure they're still necessary.
