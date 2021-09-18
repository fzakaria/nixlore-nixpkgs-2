From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: re-add isMachO helper function
Date: Sat, 18 Sep 2021 00:49:52 +0000
Message-ID: <138334.rc711414520@nixpkgs.nixlore.dev>
In-Reply-To: <138334.rc711413770@nixpkgs.nixlore.dev>
References: <138334@nixpkgs.nixlore.dev> <138334.rc711413770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138334#discussion_r711414520
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -197,6 +197,29 @@ isELF() {
> [...]
> +        # MH_MAGIC || MH_CIGAM
> +        return 0;
> +    elif [[ "$magic" = $(echo -ne "\xca\xfe\xba\xbe") || "$magic" = $(echo -ne "\xbe\xba\xfe\xca") ]]; then
> +        # FAT_MAGIC || FAT_CIGAM
> +        return 0;
> +    else
> +        return 1;
> +    fi

Not really sure how to word this, does this sound good?

```bash
# See https://github.com/NixOS/nixpkgs/pull/138334 and https://github.com/NixOS/nix/issues/5262 for the reasoning as to why these `echo -e` invocations are needed
```
