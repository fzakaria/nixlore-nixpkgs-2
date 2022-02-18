From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd-boot-builder.py: fix crash, clean up code
Date: Fri, 18 Feb 2022 07:49:47 +0000
Message-ID: <156798.c1044082403@nixpkgs.nixlore.dev>
In-Reply-To: <156798@nixpkgs.nixlore.dev>
References: <156798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156798#issuecomment-1044082403
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also looked through these changes and they are looking good to me.

This should fix #159623. 

Can I help to speed this up? (I am currently affected by this and am "motivated" :/ )
@Enzime what kind of test should be written where for this script? The only place where I see it referenced is the nix file next to it and that does only do a static code check with `mypy` during installation to the nix store:

https://github.com/NixOS/nixpkgs/blob/6471f13deae7ca4e36a6aac5b6e5ae09004ab066/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix#L50-L59

There are some tests for the systemd-boot setting in `nixos/tests/systemd-boot.nix` but the bug that should be fixed in this PR is in the python script: undefined variable `profile` in line 230:

https://github.com/NixOS/nixpkgs/blob/e2be5dc1f4f12eaab10ae2311d293c114868ca1b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L220-L230
