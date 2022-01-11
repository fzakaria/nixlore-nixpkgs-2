From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: init at 1.3.0
Date: Tue, 11 Jan 2022 05:59:33 +0000
Message-ID: <153540.c1009624089@nixpkgs.nixlore.dev>
In-Reply-To: <153540@nixpkgs.nixlore.dev>
References: <153540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153540#issuecomment-1009624089
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just like fluidd, the noVNC frontend is useless without a backend. For fluidd, the corresponding backend, moonraker, already has [a NixOS module](https://github.com/NixOS/nixpkgs/blob/79c7b6a353e22f0eec342dead0bc69fb7ce846db/nixos/modules/services/misc/moonraker.nix) so [integration is easy](https://github.com/NixOS/nixpkgs/blob/79c7b6a353e22f0eec342dead0bc69fb7ce846db/nixos/modules/services/web-apps/fluidd.nix#L40). The same isn't true for noVNC, where the backend setup is very specific to one's usage (websockify pointing to tightvnc/qemu/etc). In our case, we currently have a special setup that ties into our hypervisor configuration.

We could make a simple integration with [services.networking.websockify](https://search.nixos.org/options?channel=21.11&show=services.networking.websockify.enable&from=0&size=50&sort=relevance&type=packages&query=websockify), but it doesn't make sense for us to maintain a module that we aren't going to use ourselves (I'm collaborating with @NeverBehave here).
