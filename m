From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 07 Apr 2023 11:18:29 +0000
Message-ID: <221229.rc1160635794@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1160332187@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1160332187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1160635794
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,264 @@
> [...]
> -      "https://apps.ankiweb.net/downloads/current/${pname}-${version}-source.tgz"
> -      # "https://apps.ankiweb.net/downloads/current/${name}-source.tgz"
> -      # "http://ankisrs.net/download/mirror/${name}.tgz"
> -      # "http://ankisrs.net/download/mirror/archive/${name}.tgz"
> +  # run with 'python -m black' as part of the build process
> +  anki-build-python = python39.withPackages (ps: with ps; [
> +    pip
> +    black

It's checking formatting, yes: https://github.com/ankitects/anki/blob/76d8807315fcc2675e7fa44d9ddf3d4608efc487/build/ninja_gen/src/python.rs#L143-L199

As far as I can tell, there's no current knob to disable running that check in their build system, so I think the easiest course of action for removing that would be applying a patch to that rust code.

Adding that patch seems reasonable, sure.
