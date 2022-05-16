From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Mon, 16 May 2022 15:22:47 +0000
Message-ID: <172736.rc873860254@nixpkgs.nixlore.dev>
In-Reply-To: <172736.patch.a1cf24939404@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.patch.a1cf24939404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r873860254
X-GitHub-Login: roberth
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

Wouldn't it be simpler to make these in `fakeRootCommands`?
