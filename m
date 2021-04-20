From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index fix parameter Security default value
Date: Tue, 20 Apr 2021 17:03:56 +0000
Message-ID: <119961.c823449255@nixpkgs.nixlore.dev>
In-Reply-To: <119961@nixpkgs.nixlore.dev>
References: <119961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119961#issuecomment-823449255
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with
```nix
{ nixpkgs.overlays = [ ( self: super: {
    nix-index = pkgs.callPackage ./extra-pkgs/nix-index/default.nix {};
  } ) ]; }
```

and latest [nix-index/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/package-management/nix-index/default.nix), on linux i get


>sudo nixos-rebuild switch 
>building Nix...
>building the system configuration...
>error: anonymous function at /etc/nixos/extra-pkgs/nix-index/default.nix:1:1 called without required argument 'Security', at >/nix/var/nix/profiles/per-user/root/channels/nixos/lib/customisation.nix:69:16

a workaround is

```nix
{   nix-index = pkgs.callPackage ./extra-pkgs/nix-index/default.nix { Security = null; }; }
```
but ... better solutions?

i need to add `buildType = "debug";` to `nix-index/default.nix`
