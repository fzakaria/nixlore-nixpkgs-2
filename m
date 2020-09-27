From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-next: new function to ease testing the newest kernels
Date: Sun, 27 Sep 2020 00:55:59 +0000
Message-ID: <98865.rc495511646@nixpkgs.nixlore.dev>
In-Reply-To: <98865.rc495476531@nixpkgs.nixlore.dev>
References: <98865@nixpkgs.nixlore.dev> <98865.rc495476531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98865#discussion_r495511646
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17848,6 +17848,19 @@ in
>      ];
>    };
>  
> +  # Needs a `date` and a `sha256` argument.
> +  # Sometimes the version doesn't align with `linux_testing`. In that case specify version by hand.
> +  linux_next = args: callPackage ../os-specific/linux/kernel/linux-next.nix ({
> +    sha256 = "eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee";

This sounds interesting, didn't know about it yet! I still am unsure, if I want the download to happen with a wrong hash by default or simply having a missing argument and hence forcing the user to supply one.

But probably this is the best way. Will update to use this!
