From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fetch pffft from upstream project website instead of bitbucket
Date: Sun, 03 Jan 2021 09:46:32 +0000
Message-ID: <108287.rc550982377@nixpkgs.nixlore.dev>
In-Reply-To: <108287.rc550978441@nixpkgs.nixlore.dev>
References: <108287@nixpkgs.nixlore.dev> <108287.rc550978441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108287#discussion_r550982377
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

I have changed the hash first (I'm aware of this behavior). Here's what I did:

- change the hash to `"0000...00"` (same length)
- `nix repl -I nixpkgs=. '<nixpkgs>'`
- invoke `:b vcv-rack`
- Get the hash from failure message, and update the source
- in the repl `:r`
- then `:b vcv-rack`
- this gave me back a cached build path
