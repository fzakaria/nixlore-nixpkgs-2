From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: component packages for `bootstrap-tools`
Date: Mon, 23 Oct 2023 16:12:17 +0000
Message-ID: <260193.rc1368931731@nixpkgs.nixlore.dev>
In-Reply-To: <260193.rc1367956901@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev> <260193.rc1367956901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193#discussion_r1368931731
X-GitHub-Login: Ericson2314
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

FWIW I think we can do better than the rest of Nixpkgs by preferring Nix-language-level than shell-level abstractions. The benefit is then the final produced code that is in the derivation (try `nix derivation show | jq ...`) will have all those abstractions removed, and what is left is simple (but verbose) commands! Best of both worlds!
