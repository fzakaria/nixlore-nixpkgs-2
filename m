From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: fix build with fmt10
Date: Fri, 11 Aug 2023 23:56:38 +0000
Message-ID: <240582.rc1291899123@nixpkgs.nixlore.dev>
In-Reply-To: <240582.rc1247748304@nixpkgs.nixlore.dev>
References: <240582@nixpkgs.nixlore.dev> <240582.rc1247748304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240582#discussion_r1291899123
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
> @@ -110,7 +111,15 @@ in stdenv.mkDerivation {
> [...]
>      src = kodi_src;
> -
> +    patches = [
> +      # Fix compatiblity with fmt 10.0 (from spdlog).
> +      # Remove with the next release: https://github.com/xbmc/xbmc/pull/23453
> +      (fetchpatch {
> +        name = "Fix fmt10 compat";
> +        url = "https://github.com/xbmc/xbmc/pull/23453.patch";

Thanks! I was following the PR and rebased this when it was merged, but build just takes too long on this machine and I forgot to push/update this as I wasn't around when it finished...

I've re-checked now, everything is still in order; the pull/xx.patch file should now be stable to use as is without referring to individual commits.
