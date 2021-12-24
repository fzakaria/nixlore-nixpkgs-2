From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb-ng: init at 0.2.10
Date: Fri, 24 Dec 2021 15:32:06 +0000
Message-ID: <149382.rc775041830@nixpkgs.nixlore.dev>
In-Reply-To: <149382.rc775039011@nixpkgs.nixlore.dev>
References: <149382@nixpkgs.nixlore.dev> <149382.rc775039011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149382#discussion_r775041830
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/woeusb-ng/default.nix b/pkgs/tools/misc/woeusb-ng/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "WoeUSB";
> +    repo = "WoeUSB-ng";
> +    rev = "v${version}";
> +    sha256 = "sha256-Nsdk3SMRzj1fqLrp5Na5V3rRDMcIReL8uDb8K2GQNWI=";
> +  };
> +
> +  postInstall = ''
> +    # the maintainer suggested splitting the package into two packages, therefore the gui is removed

The initial motivation was to have a cli tool for aarch64. `woeusb` uses `syslinux`, which does not support aarch64.

The gui was never my focus.
The gui itself works with something called "polkit-1/actions". I do not know how to implement it nicely.

Is adding a "TODO" fine? or should I continue the work to include it.
