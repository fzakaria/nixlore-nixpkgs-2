From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting versions of nixos-container
Date: Thu, 04 Aug 2022 11:28:43 +0000
Message-ID: <185126.c1205129713@nixpkgs.nixlore.dev>
In-Reply-To: <185126@nixpkgs.nixlore.dev>
References: <185126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185126#issuecomment-1205129713
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing it has to do with [this line](https://github.com/NixOS/nixpkgs/blob/6b13dd0e9e7e0097bf796394386f0e88c33b172e/nixos/modules/virtualisation/nixos-containers.nix#L7) and f535d6f45ef9556d392de76c2dd1c26b436c4ea8. My NixOS is using `system.stateVersion = "19.09"`, which (I think) would explain why the xr0ng-version uses /etc/containers and not /etc/nixos-containers. Could the reload-container-script somehow use a newer stateVersion?
