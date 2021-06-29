From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Tue, 29 Jun 2021 20:10:57 +0000
Message-ID: <128503.rc660929912@nixpkgs.nixlore.dev>
In-Reply-To: <128503.rc660018277@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.rc660018277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r660929912
X-GitHub-Login: talyz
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

Well, if I understand you correctly, you're essentially saying that we shouldn't deduplicate at all - why not? There's a clear need for deduplication, as I see it, and I don't know what the harm in doing so would be, even when not strictly necessary.
