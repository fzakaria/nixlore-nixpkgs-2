From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.etils: init at 0.6.0
Date: Fri, 29 Jul 2022 17:36:43 +0000
Message-ID: <183052.rc933486881@nixpkgs.nixlore.dev>
In-Reply-To: <183052.patch.07ed3ff369fa@nixpkgs.nixlore.dev>
References: <183052@nixpkgs.nixlore.dev> <183052.patch.07ed3ff369fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183052#discussion_r933486881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etils/default.nix b/pkgs/development/python-modules/etils/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +    ++ epath
> +    ++ epy
> +    ++ etqdm
> +    ++ etree
> +    ++ etree-dm
> +    ++ etree-jax
> +    ++ etree-tf;
> +  };

```suggestion
  passthru.optional-dependencies = rec {
    array-types = enp;
    ecolab = [ jupyter numpy /* mediapy */ ]
      ++ enp ++ epy;
    edc = epy;
    enp = [ numpy ] ++ epy;
    epath = [ importlib-resources typing-extensions zipp ] ++ epy;
    epy = [ typing-extensions ];
    etqdm = [ absl-py tqdm ] ++ epy;
    etree = array-types ++ epy ++ enp ++ etqdm;
    etree-dm = [ dm-tree ] ++ etree;
    etree-jax = [ jax ] ++ etree;
    etree-tf = [ tensorflow etree ] ++ etree;
    all = array-types ++ ecolab ++ edc ++ enp ++ epath ++ epy ++ etqdm
      ++ etree ++ etree-dm ++ etree-jax ++ etree-tf;
  };
```
