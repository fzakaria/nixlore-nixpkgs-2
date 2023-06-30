From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: fix build with fmt10
Date: Fri, 30 Jun 2023 11:30:49 +0000
Message-ID: <240582.rc1247761966@nixpkgs.nixlore.dev>
In-Reply-To: <240582.rc1247748304@nixpkgs.nixlore.dev>
References: <240582@nixpkgs.nixlore.dev> <240582.rc1247748304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240582#discussion_r1247761966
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

won't be 404 but the checksum will fail, yes. As said above; this is no longer urgent let's wait for the PR to be merged; I'll mark this as draft until then
