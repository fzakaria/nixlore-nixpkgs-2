From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/update-users-groups: fix cross compilation
Date: Mon, 28 Aug 2023 09:18:19 +0000
Message-ID: <251850.rc1307171495@nixpkgs.nixlore.dev>
In-Reply-To: <251850.patch.79356d9c36f5@nixpkgs.nixlore.dev>
References: <251850@nixpkgs.nixlore.dev> <251850.patch.79356d9c36f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251850#discussion_r1307171495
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

I don't even need a module for that, it's in core: https://perldoc.perl.org/Time::Piece

```
use Time::Piece;

my $t = localtime;
print "Time is $t\n";
print "Year is ", $t->year, "\n";
```
