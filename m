From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: remove supported, replace with flakeExposed
Date: Mon, 23 May 2022 13:00:33 +0000
Message-ID: <168316.rc879428713@nixpkgs.nixlore.dev>
In-Reply-To: <168316.patch.168b92643562@nixpkgs.nixlore.dev>
References: <168316@nixpkgs.nixlore.dev> <168316.patch.168b92643562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168316#discussion_r879428713
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -8,7 +8,13 @@ rec {
>    platforms = import ./platforms.nix { inherit lib; };
>    examples = import ./examples.nix { inherit lib; };
>    architectures = import ./architectures.nix { inherit lib; };
> -  supported = import ./supported.nix { inherit lib; };

Unfortunately `lib.systems.supported.hydra` is already being used out there:

https://github.com/search?q=%22lib.systems.supported.hydra%22&type=code

If you throw an exception that contains the new name that would be acceptable, given that it's only useful in the flakes ecosystem.
