From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Mon, 15 May 2023 16:15:25 +0000
Message-ID: <167863.rc1194062147@nixpkgs.nixlore.dev>
In-Reply-To: <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r1194062147
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -48,7 +48,7 @@ sub isStatic {
>  
>          foreach my $name (@names) {
>              next if $name eq "." || $name eq "..";
> -            unless (isStatic("$path/$name")) {
> +            if (not (isStatic("$path/$name"))) {

What was the intention behind https://github.com/NixOS/nixpkgs/pull/167863/commits/e54065beccac25d181299efc303a1a7dfc3efcff Code simplification?
