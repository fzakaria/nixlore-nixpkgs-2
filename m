From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: component packages for `bootstrap-tools`
Date: Sun, 22 Oct 2023 19:22:41 +0000
Message-ID: <260193.rc1367956901@nixpkgs.nixlore.dev>
In-Reply-To: <260193.patch.63bbc321564c@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev> <260193.patch.63bbc321564c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193#discussion_r1367956901
X-GitHub-Login: SuperSandro2000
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

Can this be deduped with the musl variant?
