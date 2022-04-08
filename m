From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Fri, 08 Apr 2022 17:45:32 +0000
Message-ID: <167863.rc846353558@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc846121152@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc846121152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r846353558
X-GitHub-Login: cheriimoya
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

i think we shouldn't make the script exit at any point, as in the worst case the system is unusable after a half-way-through switch of the etc dir.
what would probably be better if we print error messages, set a "failed" variable and exit the script at the end so the user knows which files failed to chown.
same goes for the previous question about `die`
