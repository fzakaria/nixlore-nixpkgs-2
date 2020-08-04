From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: performance/readability optimization
Date: Tue, 04 Aug 2020 22:48:44 +0000
Message-ID: <94642.rc465372751@nixpkgs.nixlore.dev>
In-Reply-To: <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
References: <94642@nixpkgs.nixlore.dev> <94642.patch.6e3f4c90790f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94642#discussion_r465372751
X-GitHub-Login: Mic92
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

only 3 non-builtins left per loop iteration. It should be feasible to remove sed as well.
