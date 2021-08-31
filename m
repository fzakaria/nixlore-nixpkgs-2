From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Tue, 31 Aug 2021 07:39:48 +0000
Message-ID: <127790.rc699065598@nixpkgs.nixlore.dev>
In-Reply-To: <127790.r742381165@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev> <127790.r742381165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#discussion_r699065598
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
> @@ -100,19 +100,23 @@ re-enter the shell.
> [...]
> +mv bioc-annotation-packages.nix.new bioc-annotation-packages.nix
>  mv bioc-experiment-packages.nix.new bioc-experiment-packages.nix
>  ```
>  
> -`generate-r-packages.R <repo>` reads  `<repo>-packages.nix`, therefor the renaming.
> +`generate-r-packages.R <repo>` reads  `<repo>-packages.nix`, therefor the renaming, but sometimes a delay is needed for the OS to release locks on the new file.
> +
> +If `nix-shell generate-shell.nix` is causing a large number of packages to rebuild from source and taking too long, then any environment with both `R` and `nix-hash` should work as a substitute, as long as the packages `data.table`, `parallel` and `BiocManager` are installed and the `R` version matches master.

This shouldn't be part of the official update instructions. The provided shell should be used and not circumvented for expediency.
