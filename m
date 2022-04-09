From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sat, 09 Apr 2022 13:17:17 +0000
Message-ID: <167863.rc846630375@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc846126833@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc846126833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846630375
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

Sidenote: Perl has had support for [subroutine signatures](https://www.perl.com/article/72/2014/2/24/Perl-levels-up-with-native-subroutine-signatures/) for about 8 years now, but this feature is classified as experimental still... Hopefully that will change in 5.36.

```perl
use feature qw(signatures);
sub foo ($a, $b = "foo", @c) {
 ...
}
```
