From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 08:52:55 +0000
Message-ID: <126894.rc652487810@nixpkgs.nixlore.dev>
In-Reply-To: <126894.rc652275454@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.rc652275454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r652487810
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/drush/default.nix b/pkgs/development/tools/misc/drush/default.nix
> @@ -11,8 +12,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  src = fetchurl {
> -    url    = "https://github.com/drush-ops/drush/archive/6.1.0.tar.gz";
> +  src = fetchFromGitHub {
> +    owner = "drush-ops";
> +    repo  = pname;
> +    rev = version;
>      sha256 = "1jgnc4jjyapyn04iczvcz92ic0vq8d1w8xi55ismqyy5cxhqj6bp";

I'm pretty sure that this isn't the case for at least fetchgit since the first one does a `git clone` while `fetchFromGitHub` fetches a tarball from GitHub's API.
