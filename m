From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpaw: init at 22.8.0
Date: Tue, 06 Sep 2022 15:50:52 +0000
Message-ID: <188948.rc963881309@nixpkgs.nixlore.dev>
In-Reply-To: <188948.rc958924512@nixpkgs.nixlore.dev>
References: <188948@nixpkgs.nixlore.dev> <188948.rc958924512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188948#discussion_r963881309
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3882,6 +3882,10 @@ in {
>  
>    gpapi = callPackage ../development/python-modules/gpapi { };
>  
> +  gpaw = callPackage ../development/python-modules/gpaw {
> +    fftw = pkgs.fftw.override { enableMpi = true; };

>  I think we can even define a top-level fftwMpi attribute now.

I have added one :)

I guess multiple options are somehow valid. For now I've implemented the `propagatedBuildInputs` version.
