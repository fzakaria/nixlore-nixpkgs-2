From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Partial revert of #76542's strict hostname checks
Date: Wed, 29 Jul 2020 13:20:30 +0000
Message-ID: <94022.c665659991@nixpkgs.nixlore.dev>
In-Reply-To: <94022@nixpkgs.nixlore.dev>
References: <94022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94022#issuecomment-665659991
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another place where this might be a problem is in `nixos-rebuild --flake`

`nixos-rebuild` will use `/proc/sys/kernel/hostname` as the default flake attribute name; but  that might be formatted as an FQDN .  

However since recently `nix-instantiate` silently ignores attributes with  dots in their name https://github.com/NixOS/nix/issues/3798#issuecomment-658835766 this will lead to issues
