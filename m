From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Fri, 10 Feb 2023 09:12:38 +0000
Message-ID: <215482.rc1102487128@nixpkgs.nixlore.dev>
In-Reply-To: <215482.rc1102445960@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev> <215482.rc1102445960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#discussion_r1102487128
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

Fixed now:

```nix
nix-repl> pkgs = import ./. {}           

nix-repl> pkgs.nixosTests.k3s.multi-node
{ k3s = «derivation /nix/store/gcqm103sppa8wqbvg0dlamc6hbpcd97z-vm-test-run-k3s-1.26.1+k3s1-multi-node.drv»; k3s_1_23 = «derivation /nix/store/y1qnffj0vsrvqf5b89n6grsf51zhd35s-vm-test-run-k3s-1.23.6+k3s1-multi-node.drv»; k3s_1_24 = «derivation /nix/store/ykkly237zy9kzm5vbsnaha0mvq13kx5f-vm-test-run-k3s-1.24.4+k3s1-multi-node.drv»; k3s_1_25 = «derivation /nix/store/ykqjdwwc1qhmpi1aj1gxkh2488b7mlm7-vm-test-run-k3s-1.25.3+k3s1-multi-node.drv»; k3s_1_26 = «derivation /nix/store/gcqm103sppa8wqbvg0dlamc6hbpcd97z-vm-test-run-k3s-1.26.1+k3s1-multi-node.drv»; }

nix-repl> pkgs.nixosTests.k3s.single-node
{ k3s = «derivation /nix/store/j9xazs9bdkmjsvf1zpbvdxm6fsf4c3hn-vm-test-run-k3s-1.26.1+k3s1-single-node.drv»; k3s_1_23 = «derivation /nix/store/d947fhzjw9kric2ggk7d3bns894d9d5y-vm-test-run-k3s-1.23.6+k3s1-single-node.drv»; k3s_1_24 = «derivation /nix/store/yip0rgij0hh6ryy4rsfnf49kdc9qj4pv-vm-test-run-k3s-1.24.4+k3s1-single-node.drv»; k3s_1_25 = «derivation /nix/store/k164z1v0z5bab5ga7a7cd74sqxjzkhxl-vm-test-run-k3s-1.25.3+k3s1-single-node.drv»; k3s_1_26 = «derivation /nix/store/j9xazs9bdkmjsvf1zpbvdxm6fsf4c3hn-vm-test-run-k3s-1.26.1+k3s1-single-node.drv»; }
```
