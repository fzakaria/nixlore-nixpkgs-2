From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/k3s: fix multi-node test
Date: Sun, 30 Oct 2022 17:20:40 +0000
Message-ID: <198390.rc1008898396@nixpkgs.nixlore.dev>
In-Reply-To: <198390.rc1008858900@nixpkgs.nixlore.dev>
References: <198390@nixpkgs.nixlore.dev> <198390.rc1008858900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198390#discussion_r1008898396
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

Unfortunately I'm not super familiar with the state of Linux on arm, so I can't take this on. It does seem like rebuilding my arm box with the flag flipped works "fine" and k3s appears happy, but that's not a call I'm willing to make for everyone else :sweat_smile:
