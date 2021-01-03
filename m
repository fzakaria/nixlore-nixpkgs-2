From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fetch pffft from upstream project website instead of bitbucket
Date: Sun, 03 Jan 2021 09:39:48 +0000
Message-ID: <108287.rc550981648@nixpkgs.nixlore.dev>
In-Reply-To: <108287.rc550978441@nixpkgs.nixlore.dev>
References: <108287@nixpkgs.nixlore.dev> <108287.rc550978441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108287#discussion_r550981648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -7,10 +7,8 @@ let
> [...]
>    # building in a sandbox, we fetch the dependency source manually.
> -  pfft-source = fetchFromBitbucket {
> -    owner = "jpommier";
> -    repo = "pffft";
> -    rev = "74d7261be17cf659d5930d4830609406bd7553e3";
> +  pfft-source = fetchzip {
> +    url = "https://vcvrack.com/downloads/dep/pffft.zip";
>      sha256 = "084csgqa6f1a270bhybjayrh3mpyi2jimc87qkdgsqcp8ycsx1l1";

You can put in whatever URL you want and the hash is not invalidated. The only way I know to test this is to change the hash and test of the old one is still generated.
