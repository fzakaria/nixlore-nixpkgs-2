From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 11:28:53 +0000
Message-ID: <148535.rc762416614@nixpkgs.nixlore.dev>
In-Reply-To: <148535.rc762403837@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev> <148535.rc762403837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#discussion_r762416614
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bpf.nix b/nixos/tests/bpf.nix
> @@ -0,0 +1,25 @@
> [...]
> +  testScript = ''
> +    ## bcc
> +    # syscount -d 1 stops 1s after probe started so is good for that
> +    print(machine.succeed("syscount -d 1"))
> +
> +    ## bpftrace
> +    # list probes
> +    machine.succeed("bpftrace -l")

I think I had misunderstood this comment - I wanted to try to move the commands as runCommand in bpftrace's passthru.test, but these don't run as root so we need to keep these here.

I've added nixosTests.bpf to bpftrace and bcc's passthru.test instead so now if either change this should automatically run. I assume that's what you had intended in the first place?
