From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 11 Dec 2020 07:18:41 +0000
Message-ID: <93659.c743022342@nixpkgs.nixlore.dev>
In-Reply-To: <93659@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#issuecomment-743022342
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introducing the possiblity to `nix -L run .#nixosConfigurations.${hostName}.config.security.gnupg.agent.sendKeys`.
I've also changed `--homedir` from `/var/lib/gnupg` to `/var/lib/gnupg/.gnupg` to be able to `ssh gnupg@` without setting a `GNUPGHOME=` (though I could). At this point, I'm not making `ssh gnupg@` the default because using `root` is more straightforward for the "sending and installing secrets" use case. But the `gnupg` user and the `gnupg` group are now there to explore more use cases.
