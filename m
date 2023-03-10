From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: Fix performance problem on darwin
Date: Fri, 10 Mar 2023 08:30:07 +0000
Message-ID: <220017.c1463448296@nixpkgs.nixlore.dev>
In-Reply-To: <220017@nixpkgs.nixlore.dev>
References: <220017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220017#issuecomment-1463448296
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @azuwis amazing! To finish the comparison against `torch-bin`, can you also add a version with
> 
> ```
>         blas = prev.blas.override {
>           blasProvider = final.mkl;
>         };
> ```

I've tried override blas in https://github.com/azuwis/pianotrans/blob/61b1e61b9eaea4f926e9bf4f265bdb826e1f11da/flake.nix#L15-L17, but build failed on both x86_64-linux and x86_64-darwin https://github.com/azuwis/pianotrans/actions/runs/4382622983/jobs/7671881870
