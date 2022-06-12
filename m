From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphotos-sync: 2.14.2 -> 3.04
Date: Sun, 12 Jun 2022 22:28:47 +0000
Message-ID: <177358.rc895241706@nixpkgs.nixlore.dev>
In-Reply-To: <177358.rc895102496@nixpkgs.nixlore.dev>
References: <177358@nixpkgs.nixlore.dev> <177358.rc895102496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177358#discussion_r895241706
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gphotos-sync/default.nix b/pkgs/tools/backup/gphotos-sync/default.nix
> @@ -1,54 +1,81 @@
> [...]
>  , ffmpeg
>  }:
> -
> +let
> +  patched-google-auth-oauthlib =
> +    python3Packages.google-auth-oauthlib.overrideAttrs (_: {
> +      patches = [
> +        (fetchpatch {

I can add an override for `version`, but I'm not sure I see how that avoids the need for the patch. There's no version with that number in the upstream repo or on pypi, the author of gphotos-sync made a fork of google-auth-oauthlib and added their change there. I could override the whole `src` to use the forked repo, but a patch seems more appropriate.
