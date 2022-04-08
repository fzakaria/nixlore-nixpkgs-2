From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Fri, 08 Apr 2022 12:56:36 +0000
Message-ID: <167863.rc846084273@nixpkgs.nixlore.dev>
In-Reply-To: <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846084273
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -1,52 +1,64 @@
> [...]
>  
>      if (-d $path) {
> -        opendir DIR, "$path" or return 0;
> -        my @names = readdir DIR or die;
> -        closedir DIR;
> +        opendir(my $dir, "$path") or return 0;
> +        my @names = readdir($dir) or die("Failed reading directory `$dir`");
> +        closedir($dir);

```suggestion
        opendir(my $dh, $path) or die "Can't opendir $path: $!";
        my @names = grep { not /^\.\.?$/ } readdir($dh);
        closedir($dh);
```
- Dropping the special `.` and `..` directories is imho more appropriate here.
- Checking for failures on opendir makes more sense than in readdir()
- Double quotes are not required
- Using `$dh` as name for the directory handle makes it harder to confuse with `$dir` which could be confused for a string

Or even better, use `read_dir` from `File::Slurp`:
```perl
my @names = read_dir('/path/to/dir');
```
Sidenote: It's sometimes easier to use perl's build in `glob` or `File::Glob::bsd_glob`, which also skips dotfiles:
```
my @files = <*>;
```
