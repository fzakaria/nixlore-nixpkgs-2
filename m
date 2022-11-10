From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails cross-build a flake
Date: Thu, 10 Nov 2022 13:55:52 +0000
Message-ID: <166499.c1310316806@nixpkgs.nixlore.dev>
In-Reply-To: <166499@nixpkgs.nixlore.dev>
References: <166499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166499#issuecomment-1310316806
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing this issue building for AArch64 on x86-64 https://github.com/NixOS/nixpkgs/issues/200398.

I can't get a `nix build` with a remote builder to work either:
```
nix build -L /etc/nixos#nixosConfigurations.rasp-pi.config.system.build.toplevel --builders 'ssh://rasp-pi aarch64-linux'
error: a 'aarch64-linux' with features {} is required to build '/nix/store/vxqx0agjchd2il48p1fip5hq7apb1vhq-NetworkManager.conf.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```

https://github.com/NixOS/nixpkgs/issues/60101 seems relevant as it pertains to remote cross compilation.
