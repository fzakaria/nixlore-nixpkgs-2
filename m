From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Sun, 22 Oct 2023 16:55:24 +0000
Message-ID: <237439.rc1367937058@nixpkgs.nixlore.dev>
In-Reply-To: <237439.patch.77d50b03e438@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.patch.77d50b03e438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1367937058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -49,22 +50,25 @@ Now that this is out of the way. To add a package to Nixpkgs:
> [...]
> +
> +3. Create a `package.nix` file in the package directory, containing a Nix expression — a piece of code that describes how to build the package. In this case, it should be a _function_ that is called with the package dependencies as arguments, and returns a build of the package in the Nix store.
>  
>     ```ShellSession
> -   $ emacs pkgs/development/libraries/libfoo/default.nix
> -   $ git add pkgs/development/libraries/libfoo/default.nix
> +   $ emacs pkgs/by-name/so/some-package/package.nix
> +   $ git add pkgs/by-name/so/some-package/package.nix

IMO this should just be default.nix to follow the previous pattern. The argument for naming it package.nix is rather weak and just creates confusion since there is no real reason to name it different.
