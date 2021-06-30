From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Wed, 30 Jun 2021 22:25:34 +0000
Message-ID: <128503.rc661850202@nixpkgs.nixlore.dev>
In-Reply-To: <128503.rc660018277@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev> <128503.rc660018277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#discussion_r661850202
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

The regex and `BASH_REMATCH` are a bit ugly, but for instance
```bash
if [[ $PATH =~ ^((.*):)?"$newPath"(:(.*))?$ ]] ; then
 export PATH="$newPath${BASH_REMATCH[2]:+:${BASH_REMATCH[2]}}${BASH_REMATCH[4]:+:${BASH_REMATCH[4]}}"
else
  export PATH="$newPath${PATH:+:$PATH}"
fi
```
does the job without loops. Let's start with: does that fix the issue you want to address?
