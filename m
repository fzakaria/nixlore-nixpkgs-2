From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Wed, 08 Nov 2023 18:51:27 +0000
Message-ID: <253203.rc1387064974@nixpkgs.nixlore.dev>
In-Reply-To: <253203.rc1387054836@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev> <253203.rc1387054836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#discussion_r1387064974
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/am2r-launcher/default.nix b/pkgs/games/am2r-launcher/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +, busybox
> +, openjdk
> +, patchelf
> +, fetchFromGitHub
> +, glib-networking
> +}:
> +let
> +  am2r-run = pkgsi686Linux.buildFHSEnv {

Essentially, it creates an isolated sandbox that follows the Linux Filesystem Hierarchy Standard. In Nix, all packages live in `/nix/store/` rather than in `/lib`, `/bin`, `/usr`, etc. When running a binary that expects that sort of environment and it isn't feasible to recompile or patch via `patchelf`, `buildFHSEnv` allows Nix to construct an environment that looks like a more "normal" Linux system and includes every library/package that the binary needs. This is most extensively used for games or proprietary software, where the code is closed-source and the binary isn't really modifiable.

In this example, we're making a sandbox that contains all the 32-bit packages that the game binary needs to run. The `am2r-run-binary.patch` file also patches the launcher so that the `runner` file is launched with the `am2r-run` script. This allows the binary to run in the FHS environment and find all of its dependencies.
