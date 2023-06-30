From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: fix build with fmt10
Date: Fri, 30 Jun 2023 11:13:32 +0000
Message-ID: <240582.rc1247748304@nixpkgs.nixlore.dev>
In-Reply-To: <240582.patch.8563252c01ae@nixpkgs.nixlore.dev>
References: <240582@nixpkgs.nixlore.dev> <240582.patch.8563252c01ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240582#discussion_r1247748304
X-GitHub-Login: doronbehar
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

This URL will be 404 if the pull request will change in the future. If the PR was merged, you could have used the merge commit as the commit hash for the URL. But, since it is not yet merged, I don't think you have a choice but to put each of these commits in with it's own `fetchpatch`.
