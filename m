From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sat, 09 Apr 2022 21:28:54 +0000
Message-ID: <167863.rc846682384@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc846126833@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc846126833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846682384
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -1,52 +1,58 @@
> [...]
>  
>  # Returns 1 if the argument points to the files in /etc/static.  That
>  # means either argument is a symlink to a file in /etc/static or a
>  # directory with all children being static.
> -sub isStatic {
> -    my $path = shift;
> +sub is_static {
> +    my $path = @_;

Yes to both :) I'm good with using signatures or not.

The signature feature has been stable since 5.24, seems unlikely to change, and is widely used. I wouldn't hesitate using it in production code :-) 

- https://github.com/Perl/perl5/issues/18537 

Using `use experimental qw(signatures);` instead will mute the warning btw.
