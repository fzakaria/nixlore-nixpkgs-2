From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Fri, 08 Apr 2022 13:41:29 +0000
Message-ID: <167863.rc846124036@nixpkgs.nixlore.dev>
In-Reply-To: <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846124036
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -85,62 +94,78 @@ sub cleanup {
> [...]
> -foreach my $fn (@oldCopied) {
> +foreach my $fn (@old_copied) {
>      if (!defined $created{$fn}) {
>          $fn = "/etc/$fn";
> -        print STDERR "removing obsolete file ‘$fn’...\n";
> -        unlink "$fn";
> +        print(STDERR "removing obsolete file ‘$fn’...\n");
> +        unlink("$fn") or warn("Couldn't remove $fn");

```suggestion
        unlink($fn) or warn("Couldn't remove $fn: $!");
```

- Add `$!` to get the error
- Consider `die`
