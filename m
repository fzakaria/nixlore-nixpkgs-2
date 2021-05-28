From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] Haskell updates
Date: Fri, 28 May 2021 10:01:29 +0000
Message-ID: <123682.rc641429313@nixpkgs.nixlore.dev>
In-Reply-To: <123682.rc641418020@nixpkgs.nixlore.dev>
References: <123682@nixpkgs.nixlore.dev> <123682.rc641418020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123682#discussion_r641429313
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7138,6 +7138,14 @@ in
>  
>    nvchecker = with python3Packages; toPythonApplication nvchecker;
>  
> +  nvfetcher = with haskell.lib; overrideCabal (justStaticExecutables haskellPackages.nvfetcher) (drv: {
> +    executableToolDepends = [ makeWrapper ];
> +    postInstall = ''

I have remarked this in the corresponding PR. berberman said they will improve on this in a future PR they have planned anyways.
