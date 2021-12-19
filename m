From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/stage1: shellcheck fixes
Date: Sun, 19 Dec 2021 20:00:46 +0000
Message-ID: <151143.rc771993911@nixpkgs.nixlore.dev>
In-Reply-To: <151143.patch.7f58f54b5eaa@nixpkgs.nixlore.dev>
References: <151143@nixpkgs.nixlore.dev> <151143.patch.7f58f54b5eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151143#discussion_r771993911
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -228,6 +240,7 @@ mkdir -p /lib
>  ln -s @modulesClosure@/lib/modules /lib/modules
>  ln -s @modulesClosure@/lib/firmware /lib/firmware
>  echo @extraUtils@/bin/modprobe > /proc/sys/kernel/modprobe
> +# shellcheck disable=SC2043

This disables the rule for [the rest of the file, not just the next line](https://github.com/koalaman/shellcheck/issues/960). You might want to re-enable it after the loop or pull the loop into a function to disable only this line.
