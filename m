From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: re-add isMachO helper function
Date: Sat, 18 Sep 2021 00:44:49 +0000
Message-ID: <138334.rc711413770@nixpkgs.nixlore.dev>
In-Reply-To: <138334.patch.9d0a8da8691c@nixpkgs.nixlore.dev>
References: <138334@nixpkgs.nixlore.dev> <138334.patch.9d0a8da8691c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138334#discussion_r711413770
X-GitHub-Login: lovesegfault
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

Please add a comment documenting why these highly unintuitive `$(echo -ne "...")`'s are needed. I could easily see myself looking at this code and getting rid of the echo's thinking they were nonsense.
