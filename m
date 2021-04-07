From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelogin-oidc: init at 1.23.0
Date: Wed, 07 Apr 2021 19:51:24 +0000
Message-ID: <118694.rc609019164@nixpkgs.nixlore.dev>
In-Reply-To: <118694.rc608225343@nixpkgs.nixlore.dev>
References: <118694@nixpkgs.nixlore.dev> <118694.rc608225343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118694#discussion_r609019164
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubelogin-oidc/default.nix b/pkgs/applications/networking/cluster/kubelogin-oidc/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  subPackages = ["."];
> +
> +  vendorSha256 = "1dvrk6z6k66wawgb50n8hbgdd8fly399mlbgnvxi671vfi7lkz09";
> +
> +  postInstall = ''
> +    ln -s $out/bin/kubelogin $out/bin/kubectl-oidc_login

Probably! Both apps ship a binary called `kubelogin`.  It's somewhat unlikely that a user will need to install both simultaneously, but if that is a concern perhaps we could rename this one entirely instead of adding the symlink?
