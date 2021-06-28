From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Mon, 28 Jun 2021 18:22:26 +0000
Message-ID: <128503.rc660018277@nixpkgs.nixlore.dev>
In-Reply-To: <128503.patch.c67f885fe4cf@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.patch.c67f885fe4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r660018277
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

Are you sure `--suffix-dedup` should *move* the values to the end? What is the use case for that?

My instinct is that `--prefix` should always remove duplicates, and `--suffix` should do nothing for the values already present. I would only add the extra `-dedup` options if the performance hit is a concern.

(But take my opinions with a grain of salt, I am only here occasionally.)
