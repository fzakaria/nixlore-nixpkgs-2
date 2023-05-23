From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbugs: init at 3.2.3
Date: Tue, 23 May 2023 13:16:45 +0000
Message-ID: <233506.rc1202314629@nixpkgs.nixlore.dev>
In-Reply-To: <233506.patch.cfbff1faffc9@nixpkgs.nixlore.dev>
References: <233506@nixpkgs.nixlore.dev> <233506.patch.cfbff1faffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233506#discussion_r1202314629
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +
> +  meta = with lib; {
> +    description = "Open source program for Bayesian modelling based on MCMC";
> +    homepage = "https://www.mrc-bsu.cam.ac.uk/software/bugs/openbugs/";
> +    maintainers = with maintainers; [ andresnav ];
> +    license = licenses.gpl3;
> +  };

Given that the build depends on a separate `.so`, I assume it only works on 32 or 64-bit linux. It should specify platforms, something like

```suggestion
    platforms = [ "i686-linux" "x86_64-linux" ];
  };
```
