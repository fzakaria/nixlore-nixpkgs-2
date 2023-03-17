From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Fri, 17 Mar 2023 14:26:41 +0000
Message-ID: <167863.rc1140307925@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc1131899596@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc1131899596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r1140307925
X-GitHub-Login: cheriimoya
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

Unfortunately, in this case the signature doesn't work as `find()` won't supply an argument to the function but rather set the `$_` variable https://perldoc.perl.org/File::Find#$_-is-the-current-filename-within-that-directory
Otherwise this would've worked i think 🤔
