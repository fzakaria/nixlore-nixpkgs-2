From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: exit status 1 nixos-rebuild fails
Date: Wed, 14 Jun 2023 20:02:53 +0000
Message-ID: <223579.c1591896241@nixpkgs.nixlore.dev>
In-Reply-To: <223579@nixpkgs.nixlore.dev>
References: <223579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223579#issuecomment-1591896241
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same problem. I bisected and found that 6925777fe4c1c1581045e0e7b3f83cf01a955d87 is where the issue began. At that commit, `nix build .#systemd && sudo result/bin/bootctl install` results in no output and exit code 1. At the prior commit, systemd-boot installation succeeds.
