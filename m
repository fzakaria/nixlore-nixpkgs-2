From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Fri, 14 Jul 2023 11:21:21 +0000
Message-ID: <242681.rc1263619412@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1259298105@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1259298105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1263619412
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      repo = "gi-crystal";
> +      rev = "refs/tags/v0.16.0";
> +      name = "gi-crystal";
> +      hash = "sha256-ij4U8BoSNHpkh5SmvoH5anGB/ZdvmC5zDwJCusR/s/c=";
> +    };
> +
> +  # project dependencies
> +  dependencies = [

Do you really need to copy it, or does it assume to work in the, well, **working dir**? The latter is totally fine and happens to be done by a lot of tooling… `make` is not any different…

And still, even if it needs to be copied, having a "global" drv we can reference to copy from in future projects is to be prefered over havin copies of the same thing across several packages.
