From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: performance/readability optimization
Date: Tue, 18 Aug 2020 21:20:11 +0000
Message-ID: <94642.rc472499690@nixpkgs.nixlore.dev>
In-Reply-To: <94642.rc465372751@nixpkgs.nixlore.dev>
References: <94642@nixpkgs.nixlore.dev> <94642.rc465372751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94642#discussion_r472499690
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -84,19 +84,19 @@ patchShebangs() {
> [...]
>                  # Preserve times, see: https://github.com/NixOS/nixpkgs/pull/33281
> -                timestamp=$(mktemp)
> -                touch -r "$f" "$timestamp"
> +                timestamp=$(stat --printf "%y" "$f")
>                  sed -i -e "1 s|.*|#\!$escapedInterpreterLine|" "$f"
> -                touch -r "$timestamp" "$f"
> -                rm "$timestamp"
> +                touch --date "$timestamp" "$f"

I think doing the sed action entirely with Bash builtins will be difficult while also coping with very large scripts like, for example, those shell scripts that contains embedded binary data.
