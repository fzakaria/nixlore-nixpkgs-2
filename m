From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixopsUnstable broke after upgrade recently
Date: Wed, 06 Jul 2022 06:03:37 +0000
Message-ID: <139532.c1175816084@nixpkgs.nixlore.dev>
In-Reply-To: <139532@nixpkgs.nixlore.dev>
References: <139532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139532#issuecomment-1175816084
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth error running command `nixops info --all` from home directory:

Commands that should list the legacy deployments are known to have regressed, as NixOps2 has configurable state backends that require it to start by evaluating the network.

 - https://github.com/NixOS/nixops/issues/1461

> error: writing to file: No space left on device
> 
>        … while fetching the input 'path:/home/rebrain/nixpkgs'

It's trying to evaluate the working directory as a flake. It should try `git+file` first. NixOps doesn't seem to add `path:`, so this specific error seems to be a `nix` problem; one that will be resolved by https://github.com/NixOS/nix/pull/6530 regardless of "uri" scheme.
