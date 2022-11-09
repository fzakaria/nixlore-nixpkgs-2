From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-rebuild` doesn't work for targets with a different architecture
Date: Wed, 09 Nov 2022 15:51:50 +0000
Message-ID: <200398.c1308968437@nixpkgs.nixlore.dev>
In-Reply-To: <200398@nixpkgs.nixlore.dev>
References: <200398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200398#issuecomment-1308968437
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `nix build` doesn't seem to work either:
```
nix build -L /etc/nixos#nixosConfigurations.rasp-pi.config.system.build.toplevel --builders 'ssh://rasp-pi aarch64-linux'
error: a 'aarch64-linux' with features {} is required to build '/nix/store/vxqx0agjchd2il48p1fip5hq7apb1vhq-NetworkManager.conf.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```
