From: "LEv145" <LEv145@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: do not allow underscores in hostname
Date: Thu, 11 Aug 2022 17:56:22 +0000
Message-ID: <138978.c1212303035@nixpkgs.nixlore.dev>
In-Reply-To: <138978@nixpkgs.nixlore.dev>
References: <138978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138978#issuecomment-1212303035
X-GitHub-Login: LEv145
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
networking.hostName = "NixOS_MainPC";
```

I also ran into problems with the name with `_`
```console
$ firefox  # Ok
$ sudo nixos-rebuild switch 
...
$ firefox
No protocol specified
Error: cannot open display: :0
```

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11pre398667.39d7f929fbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
