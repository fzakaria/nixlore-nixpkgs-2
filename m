From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: init at 0.0.0+unstable=2021-09-26
Date: Thu, 30 Sep 2021 15:06:43 +0000
Message-ID: <139573.rc719502735@nixpkgs.nixlore.dev>
In-Reply-To: <139573.patch.53527927eb4c@nixpkgs.nixlore.dev>
References: <139573@nixpkgs.nixlore.dev> <139573.patch.53527927eb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139573#discussion_r719502735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12789,6 +12789,19 @@ with pkgs;
> [...]
> +    bqn-path = null;
> +  };
> +  cbqn-phase1 = callPackage ../development/interpreters/bqn/cbqn {
> +    bqn-path = "${cbqn-phase0}/bin/bqn";
> +  };
> +  cbqn-phase2 = callPackage ../development/interpreters/bqn/cbqn {
> +    bqn-path = "${cbqn-phase1}/bin/bqn";
> +  };

We don't really needs those attributes in top-level, do we? Why not hide them in the package definition?
