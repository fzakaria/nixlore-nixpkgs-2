From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseview: hotfix build
Date: Fri, 27 May 2022 18:23:57 +0000
Message-ID: <174738.rc883883699@nixpkgs.nixlore.dev>
In-Reply-To: <174738.rc883787723@nixpkgs.nixlore.dev>
References: <174738@nixpkgs.nixlore.dev> <174738.rc883787723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174738#discussion_r883883699
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29076,7 +29076,14 @@ with pkgs;
>  
>    pulseaudio-dlna = callPackage ../applications/audio/pulseaudio-dlna { };
>  
> -  pulseview = libsForQt514.callPackage ../applications/science/electronics/pulseview { };
> +  pulseview = libsForQt514.callPackage ../applications/science/electronics/pulseview {
> +    # use the same stdenv as libsForQt415 to fix build

Thanks for spotting. (I fixed it but the review widget still thinks the old code exists?)
