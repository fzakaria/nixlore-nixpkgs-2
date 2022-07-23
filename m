From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 10:47:15 +0000
Message-ID: <182218.rc928109009@nixpkgs.nixlore.dev>
In-Reply-To: <182218.patch.66327cf6873a@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.patch.66327cf6873a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928109009
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35928,7 +35928,9 @@ with pkgs;
>  
>    bcompare = libsForQt5.callPackage ../applications/version-management/bcompare {};
>  
> -  pentablet-driver = libsForQt5.callPackage ../misc/drivers/pentablet-driver { };
> +  xp-pen-deco-01-v2-driver = libsForQt5.xp-pen-deco-01-v2-driver;
> +
> +  xp-pen-g430-driver = libsForQt5.callPackage ../os-specific/linux/pentablet-drivers/xp-pen-g430-driver { };

Would you mind moving this to `qt5-packages.nix` and use `libsForQt5.xp-pen-g430-driver` here as well? Not really a blocker for this PR, but would be nice for consistency.
