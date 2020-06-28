From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] lossless-cut: Init at version 3.23.7
Date: Sun, 28 Jun 2020 03:06:28 +0000
Message-ID: <91683.rc446593371@nixpkgs.nixlore.dev>
In-Reply-To: <91683.patch.30c67b348986@nixpkgs.nixlore.dev>
References: <91683@nixpkgs.nixlore.dev> <91683.patch.30c67b348986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91683#discussion_r446593371
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lossless-cut/default.nix b/pkgs/applications/video/lossless-cut/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = name;
> +    rev = "v${version}";
> +    sha256 = "14vfmidj0m11vd1asghmcxwj102c468n6wb4swagnjzrxqh22xa3";
> +  };
> +
> +  yarnNix = ./yarn.nix;
> +  yarnLock = "${src}/yarn.lock";
> +  packageJSON = "${src}/package.json";

I guess, this relies on Import From Derivation, which is not allowed in nixpkgs. Seems like other packages put this file into nixpkgs directly.

Also these two lines seem to be set by default:
https://github.com/NixOS/nixpkgs/blob/db5bbef31fa05b9634fa6ea9a5afbea463da88ea/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L226-L227
