From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: fix build with fmt10
Date: Fri, 11 Aug 2023 18:23:57 +0000
Message-ID: <240582.rc1291660737@nixpkgs.nixlore.dev>
In-Reply-To: <240582.rc1247748304@nixpkgs.nixlore.dev>
References: <240582@nixpkgs.nixlore.dev> <240582.rc1247748304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240582#discussion_r1291660737
X-GitHub-Login: tobim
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

https://github.com/xbmc/xbmc/pull/23453 has been merged.
