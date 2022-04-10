From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sun, 10 Apr 2022 17:03:22 +0000
Message-ID: <167863.rc846814521@nixpkgs.nixlore.dev>
In-Reply-To: <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846814521
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -30,23 +32,15 @@ sub atomic_symlink {
> [...]
>      }
>  
>      if (-d $path) {
> -        opendir(my $dh, $path) or return 0;
> -        my @names = readdir($dh) or die("Failed reading directory `$dh`");
> -        closedir($dh);
> -
> +        my @names = read_dir($path) or die("Failed reading directory `$path`");

```suggestion
        my @names = read_dir($path);
```

`read_dir()`'s default failure mode is to `croak`, which triggers a fatal error. So the `die` will here only trigger if the directory is empty.
