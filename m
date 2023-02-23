From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: allow any reasonable length of build ID
Date: Thu, 23 Feb 2023 17:17:26 +0000
Message-ID: <146275.rc1116010876@nixpkgs.nixlore.dev>
In-Reply-To: <146275.rc1115032469@nixpkgs.nixlore.dev>
References: <146275@nixpkgs.nixlore.dev> <146275.rc1115032469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146275#discussion_r1116010876
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
> @@ -20,7 +20,7 @@ _separateDebugInfo() {
> 
>          # Extract the Build ID. FIXME: there's probably a cleaner way.
>          local id="$($READELF -n "$i" | sed 's/.*Build ID: \([0-9a-f]*\).*/\1/; t; d')"
> -        if [ "${#id}" != 40 ]; then
> +        if [ "${#id}" < 3 ]; then

`<` is a lexicographical compare. You probably want `-lt` for numeric comparison: `if [ "${#id}" -lt 3 ]; then`
