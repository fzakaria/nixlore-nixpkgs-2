From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] lib/meta: add getLicenseFromSpdxId function
Date: Tue, 12 Oct 2021 16:09:40 +0000
Message-ID: <141221.rc727291823@nixpkgs.nixlore.dev>
In-Reply-To: <141221.r777590620@nixpkgs.nixlore.dev>
References: <141221@nixpkgs.nixlore.dev> <141221.r777590620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141221#discussion_r727291823
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -99,4 +99,33 @@ rec {
>    availableOn = platform: pkg:
>      lib.any (platformMatch platform) pkg.meta.platforms &&
>      lib.all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or []);
> +
> +  /* Get the corresponding attribute in lib.licenses
> +     from the SPDX License string.
> +     For SPDX License, see
> +     https://docs.npmjs.com/files/package.json#license

SPDX isn't Javascript specific, we should probably link to https://spdx.org/licenses/ instead
