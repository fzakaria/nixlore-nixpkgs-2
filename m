From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fetch pffft from upstream project website instead of bitbucket
Date: Sun, 03 Jan 2021 09:10:37 +0000
Message-ID: <108287.rc550978551@nixpkgs.nixlore.dev>
In-Reply-To: <108287.rc550978441@nixpkgs.nixlore.dev>
References: <108287@nixpkgs.nixlore.dev> <108287.rc550978441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108287#discussion_r550978551
X-GitHub-Login: jpotier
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

The unpacked hash has probably not changed (calling `:b vcv-rack` in nix repl used my cached `/nix/store` version)
