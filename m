From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Fri, 08 Apr 2022 13:26:02 +0000
Message-ID: <167863.rc846109744@nixpkgs.nixlore.dev>
In-Reply-To: <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846109744
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -55,28 +61,31 @@ sub isStatic {
> [...]
> -                unlink "$_";
> +    if (-l $filename) {
> +        my $target = readlink($filename);
> +        if (substr($target, 0, length($static)) eq $static) {
> +            my $x = $static . substr($File::Find::name, length("/etc/"));
> +            # Check if symlink is still present in new etc
> +            if (not (-l $x)) {
> +                print(STDERR "removing obsolete symlink ‘$File::Find::name’...\n");

```suggestion
                warn "removing obsolete symlink ‘$File::Find::name’...\n";
```
Using `warn` is a more common way to send info to STDERR.
