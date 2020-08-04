From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patchShebangs: performance/readability optimization
Date: Tue, 04 Aug 2020 22:44:06 +0000
Message-ID: <94642.rc465371127@nixpkgs.nixlore.dev>
In-Reply-To: <94642.rc465368974@nixpkgs.nixlore.dev>
References: <94642@nixpkgs.nixlore.dev> <94642.rc465368974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94642#discussion_r465371127
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -84,19 +84,18 @@ patchShebangs() {
>          fi
> 
>          # Strip trailing whitespace introduced when no arguments are present
> -        newInterpreterLine="$(echo "$newPath $args" | sed 's/[[:space:]]*$//')"
> +        newInterpreterLine=$(sed 's/[[:space:]]*$//' <<< "$newPath $args")

It's potentially called quite often, so it is worth it.
