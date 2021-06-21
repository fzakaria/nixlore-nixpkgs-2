From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] makeWrapper: Add a test and support for deduplicated vars
Date: Mon, 21 Jun 2021 19:19:07 +0000
Message-ID: <127678.rc655642972@nixpkgs.nixlore.dev>
In-Reply-To: <127678.patch.494d2ddf1472@nixpkgs.nixlore.dev>
References: <127678@nixpkgs.nixlore.dev> <127678.patch.494d2ddf1472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127678#discussion_r655642972
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -61,13 +63,30 @@ makeWrapper() {
> [...]
>              separator="${params[$((n + 2))]}"
>              value="${params[$((n + 3))]}"
>              n=$((n + 3))
>              if test -n "$value"; then
> -                if test "$p" = "--suffix"; then
> +                if [[ "$p" == *'-dedup' ]]; then
> +                    {
> +                        # We need extended globbing for ?()

Instead of changing `extglob`, what about copying `${separator}\${$varName}${separator}` (please add correct quoting) into a temporary unexported variable? Then you can write the second line without `?()`, so you can drop `shopt`, and presumably solve @talyz's second issue.
