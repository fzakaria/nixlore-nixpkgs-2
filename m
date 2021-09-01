From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Wed, 01 Sep 2021 01:31:34 +0000
Message-ID: <127790.rc699778823@nixpkgs.nixlore.dev>
In-Reply-To: <127790.rc699065598@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev> <127790.rc699065598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#discussion_r699778823
X-GitHub-Login: PhDyellow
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

Agree. I'll remove it.
