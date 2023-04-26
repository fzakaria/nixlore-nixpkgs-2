From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neomutt: 20220429 -> 20230407
Date: Wed, 26 Apr 2023 08:40:33 +0000
Message-ID: <222716.c1523014080@nixpkgs.nixlore.dev>
In-Reply-To: <222716@nixpkgs.nixlore.dev>
References: <222716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222716#issuecomment-1523014080
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was just me failing to use `hub` correctly (which I use to check out stuff and cherry-pick it onto my nixpkgs tracking branch). Anyways, I now have a patched neomutt running:

```
❯ ~ → nix why-depends /run/current-system /nix/store/3acgsi1lrykhax0w3ic41d54jb4qsik3-neomutt-20230407 
/nix/store/q1bkggar4839vgn5135j7mfxpnh363lx-nixos-system-carsten-22.11.20230425.2bbfe52
└───/nix/store/vpj0g7jdyh50qcph2vw4fnnwm7ja6j53-etc
    └───/nix/store/xph6cmm9ifdlamzvivl0283av9pabl8q-user-environment
        └───/nix/store/jay7kzs77dnfrk43f86vq9rcqxzm8061-home-manager-path
            └───/nix/store/zkndip2dywxx2abmga69cnbqk9avnjpa-nix-neomutt-20230407
                └───/nix/store/3acgsi1lrykhax0w3ic41d54jb4qsik3-neomutt-20230407
❯ ~ → nix show-derivation /nix/store/3acgsi1lrykhax0w3ic41d54jb4qsik3-neomutt-20230407 | jq '.[].env.patches' -r
/nix/store/y3swvnxh90r63yn3vzf5d7m5rsnzlb80-fix-open-very-large-mailbox.patch
```
