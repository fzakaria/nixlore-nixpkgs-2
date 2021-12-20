From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update alsa packages
Date: Mon, 20 Dec 2021 11:00:57 +0000
Message-ID: <151357.rc772271643@nixpkgs.nixlore.dev>
In-Reply-To: <151357.rc772215275@nixpkgs.nixlore.dev>
References: <151357@nixpkgs.nixlore.dev> <151357.rc772215275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151357#discussion_r772271643
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix
> @@ -1,20 +1,19 @@
> [...]
>    };
>  
> -  patches = [ (fetchpatch {
> -    url = "https://github.com/alsa-project/alsa-firmware/commit/a8a478485a999ff9e4a8d8098107d3b946b70288.patch";
> -    sha256 = "0zd7vrgz00hn02va5bkv7qj2395a1rl6f8jq1mwbryxs7hiysb78";
> -  }) ];
> +  postPatch = ''
> +    export CC_FOR_BUILD=$CC

This seems to have fixed it, thanks!
