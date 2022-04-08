From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Fri, 08 Apr 2022 13:40:12 +0000
Message-ID: <167863.rc846122784@nixpkgs.nixlore.dev>
In-Reply-To: <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846122784
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -85,62 +94,78 @@ sub cleanup {
> [...]
>          }
> -        push @copied, $fn;
> -        print CLEAN "$fn\n";
> -    } elsif (-l "$_") {
> -        atomicSymlink "$static/$fn", $target or warn;
> +        push(@copied, $fn);
> +    } elsif (-l "$path_to_file") {
> +        atomic_symlink("$static/$fn", $target) or warn;

Add a descriptive error message to this `warn`, and consider if `die` is more appropriate.
