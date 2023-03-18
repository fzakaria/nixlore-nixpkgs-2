From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sat, 18 Mar 2023 00:36:09 +0000
Message-ID: <167863.rc1140856821@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc1131899596@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc1131899596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r1140856821
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -1,82 +1,111 @@
> [...]
> +        if (-l $filename) {
> +            my $target = readlink($filename);
> +            if (substr($target, 0, length($static)) eq $static) {
> +                my $x = $static . substr($File::Find::name, length("/etc/"));
> +                # Check if symlink is still present in new etc
> +                if (not (-l $x)) {
> +                    warn("removing obsolete symlink ‘$File::Find::name’...\n");
> +                    unlink($_) or die("Failed to remove `$_`: $!");

Yeah, sorry, you're totally right on that I think. The code does just set `$_`, passing no arguments, it seems. Setting `my $filename = $_;` and using that is the best we can do then it seems.

https://metacpan.org/release/RJBS/perl-5.36.0/source/ext/File-Find/lib/File/Find.pm#L758-761
```perl
sub find {
    my $wanted = shift;
    _find_opt(wrap_wanted($wanted), @_);
}
```
https://metacpan.org/release/RJBS/perl-5.36.0/source/ext/File-Find/lib/File/Find.pm#L713-756
```perl
sub wrap_wanted {
    my $wanted = shift;
    if ( ref($wanted) eq 'HASH' ) {
        # -- snip --
    }
    elsif( ref( $wanted ) eq 'CODE' ) {
        return { wanted => $wanted };
    }
    else {
       die 'no &wanted subroutine given';
    }
}
```
https://metacpan.org/release/RJBS/perl-5.36.0/source/ext/File-Find/lib/File/Find.pm#L126-285
```perl
sub _find_opt {
    my $wanted = shift;
# --snip --
    $wanted_callback   = $wanted->{wanted};
# --snip --
            $_ = $name if $no_chdir;
 
            { $wanted_callback->() }; # protect against wild "next"
# --snip --
}
```
