From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 22:48:06 +0000
Message-ID: <172136.rc868553319@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc867824456@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc867824456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r868553319
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
> @@ -0,0 +1,188 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  # This is primarily an IO bound build; there's little benefit to building remotely
> +  preferLocalBuild = true;
> +
> +  # All binaries are already stripped
> +  dontStrip = true;

The installation process is already 15-20 minutes, with an installed size of about 14G as of version 13.0.1. I think we can avoid unnecessary work here to save some time.
