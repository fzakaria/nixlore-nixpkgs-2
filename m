From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Tue, 29 Jun 2021 19:15:14 +0000
Message-ID: <128503.rc660896382@nixpkgs.nixlore.dev>
In-Reply-To: <128503.rc660018277@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.rc660018277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r660896382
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

After looking at this again, I really think that `--suffix` should be like `addToSearchPath`. The model is: the position of the first occurrence of an entry has a meaning (it takes precedence over the following entries), the position of the later occurrences has no meaning (except for php, but that's unintended behaviour). So it's safe to remove late occurrences, but it's not safe to remove the first one.

Hence `--prefix` should tack the entry to the left, and remove the duplicates, if any; `--suffix` should append the entry only if it's not already present.

Unfortunately that means that `--prefix` and `--suffix` must generate different code (sorry @talyz! more work I guess).

PS: and `--prefix` should only remove one entry. If there are actual duplicates, they won't come from `make-wrapper.sh`, and it's better to leave them unaltered – it means there is a bug somewhere else.
