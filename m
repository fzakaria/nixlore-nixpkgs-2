From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskellPackages.hindent: unbreak by fetching more recent source
Date: Fri, 06 Nov 2020 19:33:35 +0000
Message-ID: <101082.rc518961449@nixpkgs.nixlore.dev>
In-Reply-To: <101082.patch.c4e09adb6ed8@nixpkgs.nixlore.dev>
References: <101082@nixpkgs.nixlore.dev> <101082.patch.c4e09adb6ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101082#discussion_r518961449
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -630,14 +630,16 @@ self: super: {
>  
>    # Make elisp files available at a location where people expect it.
>    hindent = (overrideCabal super.hindent (drv: {
> +    # 2020-10-19: needs MonadFail fix, see https://github.com/mihaimaruseac/hindent/issues/570
> +    patches = [ ./patches/hindent-monadfail.patch ];

Please fetch that patch from Github instead of checking it into our repository.
