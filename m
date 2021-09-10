From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Fri, 10 Sep 2021 11:30:48 +0000
Message-ID: <137133.rc706107299@nixpkgs.nixlore.dev>
In-Reply-To: <137133.patch.f6211582a16c@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.patch.f6211582a16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r706107299
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -893,6 +893,9 @@ with pkgs;
>  
>    gobgp = callPackage ../tools/networking/gobgp { };
>  
> +  linux-router = callPackage ../tools/networking/linux-router { };
> +  linux-router-no-wifi = callPackage ../tools/networking/linux-router { useWifiDependencies = false; };

@markuskowa Would it be better to use `linux-router-no-wifi = linux-router.override { useWifiDependencies = false; };` here? (I have just seen the `override` usage with another package)
