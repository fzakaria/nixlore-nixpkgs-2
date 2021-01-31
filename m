From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/firejail: wrappedPackages
Date: Sun, 31 Jan 2021 22:21:11 +0000
Message-ID: <108204.c770461313@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204#issuecomment-770461313
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> then when in run ` nixos-rebuild build-vm -I nixpkgs=$(pwd) -I nixos-config=$(readlink -f vm.nix)` I get
> `/nix/store/him8q86pfk4yf5if00hjk1dqpkycs9nl-nixos-vm/bin/run-nixos-vm`

Hmm, with the updated config and the exact same commit and invocation I get `/nix/store/l3hn02rdsn4fj4mvwnpxiv5sp3v1fmfd-nixos-vm/bin/run-nixos-vm`.

> about the error message about environment variable size: I suppose firejail appends things to environment variable, so if it invokes itself, the environment variable size grows infinitely.

I don't see how the error message could be related to the circular wrapping issue because as you can see from my vm session above, I got this error even when the circular wrapping wasn't occurring.
