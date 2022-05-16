From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Mon, 16 May 2022 16:18:41 +0000
Message-ID: <172736.rc873917978@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc873860254@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc873860254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r873917978
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -994,4 +996,173 @@ rec {
> [...]
> +        '';
> +
> +        # https://github.com/NixOS/nix/blob/2.8.0/src/libstore/globals.hh#L464-L465
> +        sandboxBuildDir = "/build";
> +
> +        setupPackage = runCommandNoCC "setup" {} ''
> +          # Directories that are later made writable in fakeRootCommands
> +          mkdir -p "$out"{${storeDir},${sandboxBuildDir}}

Good point! Seems to work. I believe in the original PR `fakeRootCommands` didn't exist yet, so I had to use something like this back then.
