From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.24.4 -> 0.25.0
Date: Fri, 27 May 2022 17:27:49 +0000
Message-ID: <170545.rc883808256@nixpkgs.nixlore.dev>
In-Reply-To: <170545.patch.41d4a1696165@nixpkgs.nixlore.dev>
References: <170545@nixpkgs.nixlore.dev> <170545.patch.41d4a1696165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170545#discussion_r883808256
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -80,21 +80,26 @@ buildPythonApplication rec {
> [...]
> +      sha256 = "sha256-eOANfhGPMoN4FqxtIGDBu5X0O3RPLABDnL+LKqSLROI=";
>      })
> +    # Fix to ensure that files in tar files used by SSH kitten have write permissions.
> +    ./tarball-restore-write-permissions.patch
> +
> +    # Needed on darwin
> +
> +    # Get's `test_ssh_shell_integration` to pass for `zsh` when `compinit` complains about

```suggestion
    # Gets `test_ssh_shell_integration` to pass for `zsh` when `compinit` complains about
```
