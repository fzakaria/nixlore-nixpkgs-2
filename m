From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.virtualboxGuestAdditions: xserverABI
Date: Tue, 19 Apr 2022 12:29:44 +0000
Message-ID: <169177.rc853002572@nixpkgs.nixlore.dev>
In-Reply-To: <169177.patch.b8c192b98e13@nixpkgs.nixlore.dev>
References: <169177@nixpkgs.nixlore.dev> <169177.patch.b8c192b98e13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169177#discussion_r853002572
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
> @@ -5,13 +5,9 @@ let
> [...]
> -  # in case someone does just a standalone build
> -  # (not via videoDrivers = ["vboxvideo"]).
> -  # It's likely to work again in some future update.
> -  xserverABI = let abi = xserverVListFunc 0 + xserverVListFunc 1;
> -    in if abi == "119" || abi == "120" then "118" else abi;
> +  # Forced to 1.18; vboxvideo doesn't seem to provide any newer ABI,
> +  # and nixpkgs doesn't support older ABIs anymore.
> +  xserverABI = "118";

This looks much better, thank you.
