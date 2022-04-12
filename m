From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Tue, 12 Apr 2022 23:22:33 +0000
Message-ID: <168380.rc848944728@nixpkgs.nixlore.dev>
In-Reply-To: <168380.rc848598790@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev> <168380.rc848598790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#discussion_r848944728
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8325,6 +8325,16 @@ with pkgs;
>  
>    nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
>  
> +  nvidia-thrust = callPackage ../development/libraries/nvidia-thrust { };

Yes and no, they bundle it up with the cuda toolkit but it's developed separately on github. It also doesn't even require a GPU, as you can configure it to use a CPU-only backend.
