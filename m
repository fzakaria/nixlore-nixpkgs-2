From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: Fix darwin build
Date: Fri, 30 Apr 2021 11:20:29 +0000
Message-ID: <120936.rc623802887@nixpkgs.nixlore.dev>
In-Reply-To: <120936.rc623508003@nixpkgs.nixlore.dev>
References: <120936@nixpkgs.nixlore.dev> <120936.rc623508003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120936#discussion_r623802887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/default.nix b/pkgs/development/libraries/v8/default.nix
> @@ -93,16 +106,25 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [
> +    gn
> +    ninja
> +    pkg-config
> +    python
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    xcbuild
> +    darwin.DarwinTools

You are right. We should always use the smallest possible scope though and darwin should never be an input in an package like pkgs is not.
