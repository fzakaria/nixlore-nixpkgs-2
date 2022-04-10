From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sun, 10 Apr 2022 18:03:31 +0000
Message-ID: <167863.rc846821567@nixpkgs.nixlore.dev>
In-Reply-To: <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846821567
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -1,82 +1,85 @@
> [...]
> +sub atomic_symlink ($source, $target) {
>      my $tmp = "$target.tmp";
> -    unlink $tmp;
> -    symlink $source, $tmp or return 0;
> -    rename $tmp, $target or return 0;
> +    unlink($tmp);
> +    symlink($source, $tmp) or return 0;
> +    rename($tmp, $target) or return 0;

```suggestion
    symlink($source, $tmp) or return;
    rename($tmp, $target) or return;
```

`return;` is preferred to `return 0;`, for the same reason `return undef;` is discouraged

https://metacpan.org/pod/Perl::Critic::Policy::Subroutines::ProhibitExplicitReturnUndef
