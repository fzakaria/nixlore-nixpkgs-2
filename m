From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: Fix darwin build
Date: Fri, 30 Apr 2021 09:20:23 +0000
Message-ID: <120936.rc623737868@nixpkgs.nixlore.dev>
In-Reply-To: <120936.rc623508003@nixpkgs.nixlore.dev>
References: <120936@nixpkgs.nixlore.dev> <120936.rc623508003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120936#discussion_r623737868
X-GitHub-Login: talyz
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

That doesn't work, since `DarwinTools` isn't in scope and not available outside `darwin`. To make it work, the arguments have to be edited and `DarwinTools` has to be supplied manually in `all-packages.nix`.
