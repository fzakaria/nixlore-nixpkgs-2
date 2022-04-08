From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Fri, 08 Apr 2022 13:38:29 +0000
Message-ID: <167863.rc846121152@nixpkgs.nixlore.dev>
In-Reply-To: <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.patch.5559cf76265d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846121152
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -85,62 +94,78 @@ sub cleanup {
> [...]
> +                $uid = getpwnam($uid);
> +            }
> +            if ($gid !~ /^\+/msx) {
> +                $gid = getgrnam($gid);
> +            }
> +
> +            chown(int($uid), int($gid), "$target.tmp") or warn;
> +            chmod(oct($mode), "$target.tmp") or warn;

For chown and chmod: `warn` should probably be replaced with `die` here, unless there are specific reasons for the errors not being fatal. Consider `perldoc -f chown`.
```suggestion
            chown(int($uid), int($gid), "$target.tmp") or warn "chown failed: $target.tmp";
            chmod(oct($mode), "$target.tmp") or warn "chmod failed: $target.tmp";
```
