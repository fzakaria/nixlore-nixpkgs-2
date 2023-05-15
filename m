From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: patch to fix MAP_32BIT crashes, e.g. Haskell
Date: Mon, 15 May 2023 07:47:33 +0000
Message-ID: <231393.rc1193454658@nixpkgs.nixlore.dev>
In-Reply-To: <231393.patch.17d26e4c7fc1@nixpkgs.nixlore.dev>
References: <231393@nixpkgs.nixlore.dev> <231393.patch.17d26e4c7fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231393#discussion_r1193454658
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
> @@ -58,6 +58,15 @@
>      patch = ./export-rt-sched-migrate.patch;
>    };
>  
> +  make-maple-state-reusable-after-mas_empty_area = rec {
> +    name = "make-maple-state-reusable-after-mas_empty_area";
> +    patch = fetchpatch {
> +      name = name + ".patch";
> +      url = "https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git/patch/?id=39bf07d812b888b23983a9443ad967ca9b61551d";

I think we should probably vendor the patch, as there's no guarantee that it's going to stick around in a maintainer tree.
