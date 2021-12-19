From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/stage1: shellcheck fixes
Date: Sun, 19 Dec 2021 19:52:13 +0000
Message-ID: <151143.rc771993036@nixpkgs.nixlore.dev>
In-Reply-To: <151143.patch.7f58f54b5eaa@nixpkgs.nixlore.dev>
References: <151143@nixpkgs.nixlore.dev> <151143.patch.7f58f54b5eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151143#discussion_r771993036
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -152,22 +155,29 @@ exec > /tmp/stage-1-init.log.fifo 2>&1
>  # Process the kernel command line.
>  export stage2Init=/init
>  for o in $(cat /proc/cmdline); do
> +    # fixing SC2046/SC2086 (quote vars) breaks with

You can treat the command line as an array by using the `mapfile` (alias `readarray`) builtin:
```
$ diff --ignore-blank-lines <(cat /proc/cmdline) <(mapfile args < /proc/cmdline && echo "${args[@]}")
$ echo $?
0
```
