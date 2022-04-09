From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sat, 09 Apr 2022 09:37:00 +0000
Message-ID: <167863.rc846606902@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc846111461@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc846111461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846606902
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -85,62 +94,78 @@ sub cleanup {
>  my %created;
>  my @copied;
>  
> -sub link {
> -    my $fn = substr $File::Find::name, length($etc) + 1 or next;
> +sub make_symlinks {
> +    my $path_to_file = $_;

do i really want to use `shift`? i wanted to get the magic variable here, does this also work with `shift`?
