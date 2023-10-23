From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: component packages for `bootstrap-tools`
Date: Mon, 23 Oct 2023 01:06:11 +0000
Message-ID: <260193.rc1368029800@nixpkgs.nixlore.dev>
In-Reply-To: <260193.rc1367956901@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev> <260193.rc1367956901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193#discussion_r1368029800
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix
> @@ -0,0 +1,74 @@
> [...]
> +  inherit (import ./common.nix { inherit lib; }) meta;
> +  pname = "coreutils-static";
> +  version = "9.4";
> +
> +  src = fetchurl {
> +    url = "mirror://gnu/coreutils/coreutils-${version}.tar.gz";
> +    hash = "sha256-X2ANkJOXOwr+JTk9m8GMRPIjJlf0yg2V6jHHAutmtzk=";
> +  };

There's a motivation to prevent dependency cycles and rebuild loops, and favouring simpler code over deduplication. Important to the "trust" factor will be the the ability for bootstrap to be readable and understandable by end users who wish to, and duplicating code so as to not need to jump between files helps with that I think.

Hope this explanation makes sense? It's something that I need to write up as part of the documentation deliverable for the STF fund.
