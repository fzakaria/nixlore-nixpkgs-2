From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/k3s: fix multi-node test
Date: Sun, 30 Oct 2022 13:40:10 +0000
Message-ID: <198390.rc1008858900@nixpkgs.nixlore.dev>
In-Reply-To: <198390.patch.9d477c37ac1e@nixpkgs.nixlore.dev>
References: <198390@nixpkgs.nixlore.dev> <198390.patch.9d477c37ac1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198390#discussion_r1008858900
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/multi-node.nix b/nixos/tests/k3s/multi-node.nix
> @@ -138,12 +138,15 @@ import ../make-test-python.nix ({ pkgs, lib, ... }:
> [...]
> +
>        # wait for the agent to show up
>        server.wait_until_succeeds("k3s kubectl get node agent")
>  
>        for m in machines:
> -      '' # Fix-Me: Tests fail for 'aarch64-linux' as: "CONFIG_CGROUP_FREEZER: missing (fail)"
> -      + lib.optionalString (!pkgs.stdenv.isAarch64) ''m.succeed("k3s check-config")'' + ''
> +          # Fix-Me: Tests fail for 'aarch64-linux' as: "CONFIG_CGROUP_FREEZER: missing (fail)"

I'm wondering if there's any reason we don't enable this in the kernel config on aarch64?
