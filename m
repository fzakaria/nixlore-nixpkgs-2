From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boot.initrd.secrets fixes
Date: Thu, 19 Jan 2023 07:47:40 +0000
Message-ID: <210812.c1396562559@nixpkgs.nixlore.dev>
In-Reply-To: <210812@nixpkgs.nixlore.dev>
References: <210812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210812#issuecomment-1396562559
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aaand another installer test regression from this PR, also blocking the nixos-unstable channel: https://hydra.nixos.org/build/206057315
```
$ nix build -f. nixosTests.installer.simpleUefiSystemdBoot
[...]
boot-after-install # cp: cannot stat '/mnt/etc/nixos/secret': No such file or directory
[...]
(finished: cleanup, in 0.00 seconds)
# and now hanging very long; after that occasionally some additional log line
```
