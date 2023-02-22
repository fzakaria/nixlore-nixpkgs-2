From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: allow any reasonable length of build ID
Date: Wed, 22 Feb 2023 22:23:34 +0000
Message-ID: <146275.rc1115032469@nixpkgs.nixlore.dev>
In-Reply-To: <146275.patch.dc5e9b2930e2@nixpkgs.nixlore.dev>
References: <146275@nixpkgs.nixlore.dev> <146275.patch.dc5e9b2930e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146275#discussion_r1115032469
X-GitHub-Login: SuperSandro2000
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

```suggestion
        if [ "${#id}" -lt 16 ]; then
```
if llvm produces 16 bytes then we should use that as a lower limit. Otherwise collisions will happen all the time.
