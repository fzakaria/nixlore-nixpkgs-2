From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Mon, 02 Jan 2023 16:48:06 +0000
Message-ID: <206951.c1369086489@nixpkgs.nixlore.dev>
In-Reply-To: <206951@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#issuecomment-1369086489
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Are you saying that there's a way for Nix to specify a non-default port for a remote builder in the builder spec?

That would be nice, but no. I am pretty sure that such an option would be defined in either of these two files:
https://github.com/NixOS/nix/blob/master/src/libstore/ssh-store.cc
https://github.com/NixOS/nix/blob/master/src/libstore/legacy-ssh-store.cc
(I don't really understand why Nix doesn't allow some way of just supplying verbatim options to openssh (at least with `nix-build`, it is simply calling `ssh`, which needs to be on the PATH that `nix-build` get's called with). Maybe to not commit to using the openssh CLI?)

What I was saying is that currently (I assume this is the default when not supplying `virtualisation.forwardPorts.*.host.address`) qemu is binding (and thus blocking) port 22 on all IPv4 (and v6?) addresses and interfaces, while a single (v4 or v6) address on only the loopback is enough for a local nix command to connect to. Even without a firewall, others in your network will no longer be able to use your VM, and other services can listen on TCP port 22, as long as they specify an interfacee/address other than the one used by the VM (or (implicitly) a wildcard that includes it, like `""`, `*`, `0.0.0.0`, etc, depending on the API).
