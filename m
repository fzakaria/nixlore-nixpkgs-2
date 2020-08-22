From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Sat, 22 Aug 2020 15:41:43 +0000
Message-ID: <95369.rc475102559@nixpkgs.nixlore.dev>
In-Reply-To: <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r475102559
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1445,6 +1445,43 @@ self: super: {
> [...]
> +     };
> +     list-t = dontCheck (unmarkBroken self.list-t);
> +     };
> +     #ekg-json = unmarkBroken self.ekg-json;
> +     list-t = dontCheck (unmarkBroken self.list-t);
> +     witherable = self.witherable.override {
> +         monoidal-containers = doJailbreak self.monoidal-containers;
> +     };

Two things here:
1) All those overrides which don‘t change the version of a package should be done as global overrides and not just for graphql-engine. That has the huge advantage that you only need to do `list-t = dontCheck super.list-t` and then it is fixed as a dependency for all packages that need it and also that it has its own hydra job.
2) There shouldn‘t be any need to use `unmarkBroken`. Remove the package from the `configuration-hackage2nix.yaml`broken packages list and then regenerate `hackage-packages.nix`. Then the packages are not created with the `broken` flag.
