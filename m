From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Thu, 09 Sep 2021 11:18:45 +0000
Message-ID: <137133.rc705232422@nixpkgs.nixlore.dev>
In-Reply-To: <137133.patch.f6211582a16c@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.patch.f6211582a16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r705232422
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +assert useHaveged        -> !isNull haveged;
> +assert useNetworkManager -> !isNull networkmanager;
> +assert useWirelessTools  -> !isNull wirelesstools;
> +assert useQrencode       -> !isNull qrencode;
> +
> +with lib;
> +
> +let

This `let` can be moved directly to install phase as `binPath` is only used there. e.g.:
```
installPhase = let 
 ....
in ''
```
