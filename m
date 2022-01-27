From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] root: tweak build flags and wrapping flags for auxiliary programs.
Date: Thu, 27 Jan 2022 23:31:40 +0000
Message-ID: <157069.rc794086508@nixpkgs.nixlore.dev>
In-Reply-To: <157069.rc794079044@nixpkgs.nixlore.dev>
References: <157069@nixpkgs.nixlore.dev> <157069.rc794079044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157069#discussion_r794086508
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -176,7 +176,8 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      for prog in rootbrowse rootcp rooteventselector rootls rootmkdir rootmv rootprint rootrm rootslimtree; do
>        wrapProgram "$out/bin/$prog" \
> -        --prefix PYTHONPATH : "$out/lib"
> +        --set PYTHONPATH "$out/lib" \
> +        --set LD_LIBRARY_PATH "$out/lib"

I think for newer macOS the `DYLD_LIBRARY_PATH` setting is ineffective by default? But I guess there's no harm to do this.
