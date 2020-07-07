From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mario: init at version 0.0.155
Date: Tue, 07 Jul 2020 23:15:16 +0000
Message-ID: <90695.rc451195003@nixpkgs.nixlore.dev>
In-Reply-To: <90695.patch.83d978c71bfc@nixpkgs.nixlore.dev>
References: <90695@nixpkgs.nixlore.dev> <90695.patch.83d978c71bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90695#discussion_r451195003
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mario/default.nix b/pkgs/applications/misc/mario/default.nix
> @@ -0,0 +1,54 @@
> +{ lib, poetry2nix, fetchFromGitHub, python3Packages }:
> +
> +poetry2nix.mkPoetryApplication rec {
> +  src = python3Packages.fetchPypi {
> +    pname = "mario";
> +    version = "v0.0.155";
> +    sha256 = "0ks95wchym32bv6h8cdqzzx67z5f46gxhc1k704w58i74vygm8p1";
> +  };

Wait no, false diagnosis. The problem is that poetry2nix can't use `builtins.fromTOML` without IFD if the file it needs to read is built from a derivation, which is what is done here.

So instead what you need to do is copy the `pyproject.toml` and `poetry.lock` files into the `mario` directory, then assigning `projectDir = ./.`, so those files are used instead. Then no IFD is needed. This is also how poetry itself is packaged in nixpkgs, see https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry for an example.
