From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Mon, 02 Feb 2026 10:54:41 +0000
Message-ID: <225601.c3834402008@nixpkgs.nixlore.dev>
In-Reply-To: <225601@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#issuecomment-3834402008
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > mkSecrets is also quite useful for hiding something like the port since it can be used to narrow down which router might be yours
> 
> It sounds like a better strategy would be to just stick to defaults, at least in this example, i2pd already randomly chooses port by default.

The issue is that the port that is randomly chosen by i2pd will be firewalled unless you disable the NixOS firewall completely or blanket open a range of ports that i2pd can choose which is quite big so it's not much different from disabling the firewall.

Currently I specify the same port manually in the firewall configuration and the i2pd configuration, Unfortunately this stops the port from being randomly generated and I can only do this because my nix configuration is private. But I don't know of any better options. i2p can run with a firewalled port but for the best performance it is recommended to open the port.

But even if this PR adds a way to secretly specify the i2pd port, it will still be static and it will still have to be specified in plain text in the firewall rule definition because as far as I know the NixOS firewall module doesn't support secrets.
