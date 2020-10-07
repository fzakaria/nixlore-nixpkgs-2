From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Wed, 07 Oct 2020 21:38:52 +0000
Message-ID: <92708.rc501325259@nixpkgs.nixlore.dev>
In-Reply-To: <92708.rc501012266@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.rc501012266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r501325259
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjpeg-turbo/default.nix b/pkgs/development/libraries/libjpeg-turbo/default.nix
> @@ -1,37 +1,29 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
> -    sha256 = "01ill8bgjyk582wipx7sh7gj2nidylpbzvwhx0wkcm6mxx3qbp9k";
> +  src = fetchFromGitHub {
> +	  owner = "libjpeg-turbo";
> +	  repo = "libjpeg-turbo";
> +	  rev = "2.0.5";

Whatever happens, it's got to match `version` a few lines above.

Where possible people generally do one commit per package in PRs. But this only makes sense when you can put them in an order that doesn't leave anything broken in its in-between states. I think you can probably do that if you put the `libtiff` and `libjpeg-turbo` changes first...

(it'll also allow you to more specifically target the commit messages)
