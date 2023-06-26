From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.cchardet
Date: Mon, 26 Jun 2023 01:18:43 +0000
Message-ID: <239816.c1606393347@nixpkgs.nixlore.dev>
In-Reply-To: <239816@nixpkgs.nixlore.dev>
References: <239816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239816#issuecomment-1606393347
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak greetings ! builds for me

```
git checkout c873717c6f81082f7cf8302017971520495a75fe
Note: switching to 'c873717c6f81082f7cf8302017971520495a75fe'.
```

```
nix-build -A python311Packages.cchardet
/nix/store/0klkk49c1vk8v6lk2jw0xx7ykz12m2ak-python3.11-faust-cchardet-2.1.18
```

```
 nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.9, NixOS, 23.11 (Tapir), 23.11.20230622.c44a3b0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

I've noticed that hash is different, maybe something in your overlays ?

can you try
 `nix build github:nixos/nixpkgs?rev=c873717c6f81082f7cf8302017971520495a75fe#python311Packages.cchardet`
