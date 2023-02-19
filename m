From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.tdlib: unbreak
Date: Sun, 19 Feb 2023 11:22:26 +0000
Message-ID: <217091.rc1111217143@nixpkgs.nixlore.dev>
In-Reply-To: <217091.patch.08fddc406abc@nixpkgs.nixlore.dev>
References: <217091@nixpkgs.nixlore.dev> <217091.patch.08fddc406abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217091#discussion_r1111217143
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -372,6 +372,18 @@ self: super: {
> [...]
> +  tdlib = appendPatch (fetchpatch {
> +    # poscat0x04/tdlib#3
> +    url = "https://github.com/poscat0x04/tdlib/commit/8eb9ecbc98c65a715469fdb8b67793ab375eda31.patch";
> +    hash = "sha256-vEI7fTsiafNGBBl4VUXVCClW6xKLi+iK53fjcubgkpc=";
> +  }) (doJailbreak super.tdlib) ;
> +  tdlib-types = doJailbreak super.tdlib-types;
> +  tdlib-gen = doJailbreak super.tdlib-gen;
> +  language-tl = unmarkBroken (doJailbreak super.language-tl);  # poscat0x04/language-tl#1

Instead of using this band aid function, usually it makes more sense to update the `broken.yaml` configuration file and run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh`. To save another roundtrip I've done this for you in e7054c7d32f34771fe19508bef475ce9781d7443.
