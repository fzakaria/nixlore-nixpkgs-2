From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphotos-sync: 2.14.2 -> 3.04
Date: Thu, 16 Jun 2022 22:48:45 +0000
Message-ID: <177358.rc899624206@nixpkgs.nixlore.dev>
In-Reply-To: <177358.rc895102496@nixpkgs.nixlore.dev>
References: <177358@nixpkgs.nixlore.dev> <177358.rc895102496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177358#discussion_r899624206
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

I was thinking about the case where `google-auth-oauthlib` was updated (say due to a a security issue) and we wanted to get that update asap. But overall I agree `src` is less likely to break, so I've changed it.
