From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Wed, 30 Jun 2021 19:15:06 +0000
Message-ID: <128503.rc661745876@nixpkgs.nixlore.dev>
In-Reply-To: <128503.rc660018277@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.rc660018277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r661745876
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

Thanks! `suffix` looks right to me. It could be pulled out of `dedupAdd` now, but we can talk style once it's settled.

Re `prefix`, I am still doubtful on full deduplication. I don't like that every wrapper in nixpkgs has to walk through every entry, it's a big tradeoff. Wrappers should do exactly what they need, and nothing more.

Are you sure that my suggested strategy does not work (i.e. `prefix` checks & removes only the first instance, which can be done without a loop)? Is there a scenario I am missing?
