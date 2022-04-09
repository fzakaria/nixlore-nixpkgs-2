From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sat, 09 Apr 2022 15:09:10 +0000
Message-ID: <167863.rc846645305@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc846111461@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc846111461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846645305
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

yeah, just changed it so the code gets more readable (imho)
