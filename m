From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/update-users-groups: fix cross compilation
Date: Mon, 28 Aug 2023 09:20:27 +0000
Message-ID: <251850.rc1307173609@nixpkgs.nixlore.dev>
In-Reply-To: <251850.rc1307171495@nixpkgs.nixlore.dev>
References: <251850@nixpkgs.nixlore.dev> <251850.rc1307171495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251850#discussion_r1307173609
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -648,7 +648,7 @@ in {
>          install -m 0700 -d /root
>          install -m 0755 -d /home
>  
> -        ${pkgs.perl.withPackages (p: [ p.FileSlurp p.JSON p.DateTime ])}/bin/perl \
> +        ${pkgs.perl.withPackages (p: [ p.FileSlurp p.JSON p.TimePiece ])}/bin/perl \

```suggestion
        ${pkgs.perl.withPackages (p: [ p.FileSlurp p.JSON ])}/bin/perl \
```
