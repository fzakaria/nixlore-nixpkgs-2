From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Fri, 29 Jul 2022 22:41:01 +0000
Message-ID: <181963.r1056052774@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#pullrequestreview-1056052774
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> /private/tmp/nix-build-ble.sh.drv-0/source/out/lib/test-main.sh:54:
>     ble/util/readlink f.txt
>     [[ $ret != /* ]] && ret=${PWD%/}/$ret
> --- 39858.ret.expect    2022-07-24 15:32:44.000000000 +0000
> +++ 39858.ret.result    2022-07-24 15:32:44.000000000 +0000
> @@ -1 +1 @@
> -/tmp/blesh/301/39761.test/39858.d/ab/cd/ef/file.txt
> +/private/tmp/blesh/301/39761.test/39858.d/ab/cd/ef/file.txt
>
>  94.7% [section] ble/main: 18/19 (1 fail, 0 crash, 0 skip)
> ```

@aiotter I have added a fix for the remaining test failure (https://github.com/NixOS/nixpkgs/pull/181963#issuecomment-1193345812) in ble.sh commit [a22e145 @ akinomyoga/ble.sh](https://github.com/akinomyoga/ble.sh/commit/a22e14578bb4664ee20fb9e32d1086f386b9853b). Could you check if the `make check` problem is finally solved in macOS?

I have also tested the blesh package in nixpkgs, but I have noticed a few points. I have added comments in the code in this PR (although you might want to open a new PR). Could you also take a look at them?

As discussed in https://github.com/NixOS/nixpkgs/pull/181963#discussion_r923973307, I have added a stub on the installation instruction in [ble.sh Wiki](https://github.com/akinomyoga/ble.sh/wiki/Manual-A1-Installation#user-content-nixpkgs). Could you edit the page?

----

Another naive question is where the users are supposed to report an issue of a specific package in nixpkgs. Is there a standard place to report them? Or do we need to contact the package maintainer by directly sending emails or by means that each maintainer specifies? Or can we just open an issue in the upstream nixpkgs (this repository)?
