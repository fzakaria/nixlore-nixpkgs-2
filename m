From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TigerVNC: .vncserver-wrapped: couldn't find "xinit" on your PATH.
Date: Thu, 09 Nov 2023 12:17:53 +0000
Message-ID: <109500.c1803725053@nixpkgs.nixlore.dev>
In-Reply-To: <109500@nixpkgs.nixlore.dev>
References: <109500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109500#issuecomment-1803725053
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, you should be able to add the `xorg.xinit` package to the list of packages required in `PATH` of the systemd service using [`systemd.services.<name>.path`](https://search.nixos.org/options?channel=23.05&show=systemd.services.%3Cname%3E.path&from=300&size=50&sort=alpha_asc&type=packages&query=systemd+unit) ([source](https://github.com/NixOS/nixpkgs/blob/41de143fda10e33be0f47eab2bfe08a50f234267/nixos/lib/systemd-unit-options.nix#L294-L303)).

The proper fix would probably be adding `xorg.xinit` to the list of dependencies for tigervnc
