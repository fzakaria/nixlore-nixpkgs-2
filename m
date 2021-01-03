From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fetch pffft from upstream project website instead of bitbucket
Date: Sun, 03 Jan 2021 08:55:42 +0000
Message-ID: <108287.rc550976913@nixpkgs.nixlore.dev>
In-Reply-To: <108287.rc550974070@nixpkgs.nixlore.dev>
References: <108287@nixpkgs.nixlore.dev> <108287.rc550974070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108287#discussion_r550976913
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -7,10 +7,8 @@ let
> [...]
>    # `glfw` submodule (see above) and because we can not access the network when
>    # building in a sandbox, we fetch the dependency source manually.
> -  pfft-source = fetchFromBitbucket {
> -    owner = "jpommier";
> -    repo = "pffft";
> -    rev = "74d7261be17cf659d5930d4830609406bd7553e3";
> +  pfft-source = fetchzip {
> +    url = "https://vcvrack.com/downloads/dep/pffft.zip";

Good thought! Here it is: https://web.archive.org/web/20210103085010/https://vcvrack.com/downloads/dep/pffft.zip

Please note that the archive is still available at https://bitbucket.org/jpommier/pffft/get/74d7261be17cf659d5930d4830609406bd7553e3.tar.gz for the time being as well. I think we're covered.
