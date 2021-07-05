From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Mon, 05 Jul 2021 22:08:30 +0000
Message-ID: <128503.rc664140285@nixpkgs.nixlore.dev>
In-Reply-To: <128503.rc660018277@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.rc660018277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r664140285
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

Yeah, that was not great. What about generating something like
```bash
PATH="${PATH:+:$PATH:}"        # add extra separators on both sides if nonempty
PATH="${PATH/:"/nix/foo":/:}"  # remove first (?) /nix/foo
PATH="${PATH/:"/nix/bar":/:}"  # remove /nix/bar
PATH="${PATH/:"/nix/baz":/:}"  # remove /nix/baz
export PATH="/nix/foo:/nix/bar:/nix/baz${PATH%:}" # prepend all values, drop extra trailing separator
```
?
