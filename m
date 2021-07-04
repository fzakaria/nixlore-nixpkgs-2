From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Sun, 04 Jul 2021 11:28:20 +0000
Message-ID: <128503.rc663489440@nixpkgs.nixlore.dev>
In-Reply-To: <128503.rc660018277@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.rc660018277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r663489440
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -23,6 +23,8 @@ assertExecutable() {
>  
>  # --prefix          ENV SEP VAL   : suffix/prefix ENV with VAL, separated by SEP
>  # --suffix
> +# --prefix-dedup    ENV SEP VAL   : same as --prefix/--suffix, but adding the same value twice skips it
> +# --suffix-dedup

Just realised that there *is* a reasonable way without regular expressions (and ~~POSIX~~ *almost* POSIX for what it's worth).
```bash
export PATH="$newPath${PATH:+:${PATH%%:$newPath}}"
[[ "$PATH" == *:"$newPath":* ]] && export PATH="${PATH%%:$newPath:*}:${PATH#*:$newPath:}"
```
This may be more readable. It may also remove two instances of `$newPath`, but that should be fine. Similar cost? I have absolutely no idea.

...opinions?
