From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Fri, 10 Feb 2023 10:39:57 +0000
Message-ID: <215482.rc1102590420@nixpkgs.nixlore.dev>
In-Reply-To: <215482.rc1102445960@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev> <215482.rc1102445960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#discussion_r1102590420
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

https://github.com/NixOS/nixpkgs/pull/215482#issuecomment-1424222311 was due to this nesting. Works fine now that the attrsets only contain derivations and aren't nested anymore. I.e. `nix-build -A nixosTests.k3s.multi-node`.
