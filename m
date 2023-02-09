From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Thu, 09 Feb 2023 16:11:43 +0000
Message-ID: <215482.rc1101708250@nixpkgs.nixlore.dev>
In-Reply-To: <215482.patch.0ca947e125c5@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev> <215482.patch.0ca947e125c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#discussion_r1101708250
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
> @@ -1,9 +1,18 @@
> [...]
> +  oneTest = k3s: {
> +    # Run a single node k3s cluster and verify a pod can run
> +    "single-node-${k3s.name}" = import ./single-node.nix { inherit system pkgs k3s; };
> +    # Run a multi-node k3s cluster and verify pod networking works across nodes
> +    "multi-node-${k3s.name}" = import ./multi-node.nix { inherit system pkgs k3s; };
> +  };
> +in
> +builtins.foldl' (allTests: k3s: allTests // (oneTest k3s)) { } allK3s

```suggestion
lib.mapAttrs (_: k3s: oneTest k3s) allK3s
```
