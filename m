From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: init
Date: Thu, 26 Jan 2023 20:04:43 +0000
Message-ID: <210102.rc1088289173@nixpkgs.nixlore.dev>
In-Reply-To: <210102.patch.96ebc83053b1@nixpkgs.nixlore.dev>
References: <210102@nixpkgs.nixlore.dev> <210102.patch.96ebc83053b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210102#discussion_r1088289173
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deterministic-uname/deterministic-uname.sh b/pkgs/build-support/deterministic-uname/deterministic-uname.sh
> @@ -0,0 +1,175 @@
> [...]
> +#  Darwin *nodename* 22.1.0 Darwin Kernel Version 22.1.0: Sun Oct  9 20:14:30 PDT 2022; root:xnu-8792.41.9~2/RELEASE_ARM64_T8103 arm64 arm Darwin
> +# NixOS:
> +#  Linux *nodename* 6.0.13 #1-NixOS SMP PREEMPT_DYNAMIC Wed Dec 14 10:41:06 UTC 2022 x86_64 GNU/Linux
> +if [[ "$all" = "1" ]]; then
> +    echo -n "$KERNEL_NAME_VAL $NODENAME_VAL $KERNEL_RELEASE_VAL $KERNEL_VERSION_VAL $MACHINE_VAL"
> +    # in help:  except omit -p and -i if unknown.
> +    #echo -n "$PROCESSOR_VAL $HARDWARE_PLATFORM_VAL\n"
> +    echo -n "$OPERATING_SYSTEM_VAL"

Whitespace is missing:
```
$ nix shell nixpkgs#deterministic-uname -c uname -a
Linux nixpkgs unknown #1-NixOS Tue Jan 1 00:00:00 UTC 1980 x86_64GNU/Linux
```
