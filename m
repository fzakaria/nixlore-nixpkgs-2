From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nsd: symlink conf file to /etc/nsd
Date: Fri, 26 Jun 2020 07:38:43 +0000
Message-ID: <91514.c650030465@nixpkgs.nixlore.dev>
In-Reply-To: <91514@nixpkgs.nixlore.dev>
References: <91514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91514#issuecomment-650030465
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NinjaTrappeur Yea, this needs a change. The reason for this is that all nsd binaries installed on the system (like `nsd-control`) need access to the config file to work. Back than I did not want to further clutter `/etc` but today this might be the better solution: Either symlink the config file to `/etc/nsd/nsd.conf` (better compatibilty) or maybe symlink it to nsd’s `stateDir` (like other services do it; better for NixOS users and worse for others) and use this path for the config file in the derivation. I am in favor of symlinking it to `/etc`. Just let me know if you are going to do the change or if I should do it.
