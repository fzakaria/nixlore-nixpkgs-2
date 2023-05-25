From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.mountHostNixStore` option
Date: Thu, 25 May 2023 10:21:20 +0000
Message-ID: <227881.c1562655817@nixpkgs.nixlore.dev>
In-Reply-To: <227881@nixpkgs.nixlore.dev>
References: <227881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227881#issuecomment-1562655817
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke the initrd-luks-empty-passphrase NixOS test.

*Root cause*:

Overlay filesystem mounting of `/nix/store` happens too late, therefore, when the test tries to exercise "wrong keyfile", etc. It cannot boot the stage 2 init script as the store is not available.

Mounting the host Nix store was hiding this issue because well,  you never had to worry about mounting the Nix store at the right moment.

I believe that by moving the `/nix/store` mounting in `fileSystems` and marking them `neededForBoot = true;`, we can fix all the tests like those.
