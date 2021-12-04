From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 09:07:00 +0000
Message-ID: <148535.rc762404725@nixpkgs.nixlore.dev>
In-Reply-To: <148535.rc762403837@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev> <148535.rc762403837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#discussion_r762404725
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

I just found out about passthru.tests earlier today when trying to get OfBorg to run tests for me -- I think that's a great idea.
We do need this kind of tests for programs.bcc.enable though so should I just leave the bcc one there, or is the module simple enough (it's really just extra packages...) that this could go to bcc's passthru.tests instead as well? If that's easier to get coverage I'd be for moving it.

I'll do this as soon as I figure bcc's build first and check the exact syntax. Gotta afk a bit, might be a while - marking this PR draft for now.
