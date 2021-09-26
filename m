From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: allow system resolvconf implementation if available
Date: Sun, 26 Sep 2021 16:46:30 +0000
Message-ID: <139530.c927335154@nixpkgs.nixlore.dev>
In-Reply-To: <139530@nixpkgs.nixlore.dev>
References: <139530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139530#issuecomment-927335154
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This moves openresolv to the end of PATH, but it doesn't actually handle prioritization based on whether the user has configured their system to use systemd-resolvd.

Right. There is no way to do this on a package level - we don't know at this stage how the package is being end up used. However the assumption is that if the user use any of the two on NixOS or on any other Linux distribution the prioritization is already done and if not than we assume openresolv is fine. There is a nixos module configures the system to use openresolv, same for systemd-resolved: https://github.com/NixOS/nixpkgs/blob/9eb60cdf4e2755c06298ad0404afaf3aa4de07b2/nixos/modules/config/resolvconf.nix#L127
