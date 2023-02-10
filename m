From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Fri, 10 Feb 2023 09:10:50 +0000
Message-ID: <215482.rc1102484957@nixpkgs.nixlore.dev>
In-Reply-To: <215482.rc1102445960@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev> <215482.rc1102445960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#discussion_r1102484957
X-GitHub-Login: yajo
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

AFAICS it should be OK:

https://github.com/NixOS/nixpkgs/blob/e77913a680bc9e7bfd2c93047ecfd6697e2402d7/nixos/tests/all-tests.nix#L20-L34

https://github.com/NixOS/nixpkgs/blob/e77913a680bc9e7bfd2c93047ecfd6697e2402d7/nixos/tests/all-tests.nix#L299

However, still worried about https://github.com/NixOS/nixpkgs/pull/215482#issuecomment-1424222311.

Is there any way to actually check that the test is being executed?
