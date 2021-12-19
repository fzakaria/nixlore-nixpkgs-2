From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/stage1: shellcheck fixes
Date: Sun, 19 Dec 2021 19:53:52 +0000
Message-ID: <151143.rc771993205@nixpkgs.nixlore.dev>
In-Reply-To: <151143.patch.7f58f54b5eaa@nixpkgs.nixlore.dev>
References: <151143@nixpkgs.nixlore.dev> <151143.patch.7f58f54b5eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151143#discussion_r771993205
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -152,22 +155,29 @@ exec > /tmp/stage-1-init.log.fifo 2>&1
> [...]
>  export stage2Init=/init
>  for o in $(cat /proc/cmdline); do
> +    # fixing SC2046/SC2086 (quote vars) breaks with
> +    # switch_root: can't execute '': No such file or directory
>      case $o in
>          console=*)
> +            # shellcheck disable=SC2046,SC2086,SC1097
>              set -- $(IFS==; echo $o)

You can achieve the same with quoted variables by using `tr`:
```
$ o=bar=baz
$ echo $(IFS==; echo $o)
bar baz
$ tr = ' ' <<< "$o"
bar baz
```
Probably not relevant if you're treating /proc/cmdline as an array, though.
