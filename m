From: "vsoch" <vsoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caliper: init add 2.8.0
Date: Sat, 23 Dec 2023 06:36:23 +0000
Message-ID: <198721.rc1435503045@nixpkgs.nixlore.dev>
In-Reply-To: <198721.rc1016496611@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev> <198721.rc1016496611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721#discussion_r1435503045
X-GitHub-Login: vsoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/caliper/default.nix b/pkgs/development/libraries/caliper/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +let
> +   onOffBool = b: if b then "ON" else "OFF";
> +   withMPI = (withMpich == true || withOpenmpi == true);
> +in
> +
> +# We can't have both mpis being used (is this the right way to do this?)
> +assert (withMpich && !withOpenmpi) || (!withMpich && withOpenmpi) || (!withMpich && !withOpenmpi);

I didn't see how the suggested change above was different?
