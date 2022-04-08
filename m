From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Fri, 08 Apr 2022 13:29:47 +0000
Message-ID: <167863.rc846113218@nixpkgs.nixlore.dev>
In-Reply-To: <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846113218
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -85,62 +94,78 @@ sub cleanup {
> [...]
> -            $uid = getpwnam $uid unless $uid =~ /^\+/;
> -            $gid = getgrnam $gid unless $gid =~ /^\+/;
> -            chown int($uid), int($gid), "$target.tmp" or warn;
> -            chmod oct($mode), "$target.tmp" or warn;
> -            rename "$target.tmp", $target or warn;
> +            chomp(my $uid = read_file("$path_to_file.uid"));
> +            chomp(my $gid = read_file("$path_to_file.gid"));
> +            copy("$static/$fn", "$target.tmp") or warn;

```suggestion
            copy("$static/$fn", "$target.tmp") or warn "Copy failed: $!";
```
Include error messages. Also, maybe this should be `die` instead?
