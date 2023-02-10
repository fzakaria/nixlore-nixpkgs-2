From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Fri, 10 Feb 2023 08:46:32 +0000
Message-ID: <215482.rc1102445960@nixpkgs.nixlore.dev>
In-Reply-To: <215482.patch.0ca947e125c5@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev> <215482.patch.0ca947e125c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#discussion_r1102445960
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
> @@ -1,9 +1,22 @@
> [...]
> +    ;
> +  };
> +  oneTest = k3s: {
> +    # Run a single node k3s cluster and verify a pod can run
> +    single-node = import ./single-node.nix { inherit system pkgs k3s; };
> +    # Run a multi-node k3s cluster and verify pod networking works across nodes
> +    multi-node = import ./multi-node.nix { inherit system pkgs k3s; };
> +  };

Not too sure about this structure. This way we get `nixosTests.k3s = { k3s_1_23 = { single-mode = <drv>; multi-mode = <drv>; }; ... };`

I think it'd be better to have `nixosTests.k3s-single-mode = { k3s_1_23 = <drv>; };` and `nixosTests.k3s-multi-mode = { k3s_1_23 = <drv>; };`. This can be instantiated more easily.
