From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 08:55:26 +0000
Message-ID: <148535.rc762403837@nixpkgs.nixlore.dev>
In-Reply-To: <148535.patch.559fe436657b@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev> <148535.patch.559fe436657b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#discussion_r762403837
X-GitHub-Login: Mic92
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

This test can be added to `passthru.tests` of the bpftrace package.
