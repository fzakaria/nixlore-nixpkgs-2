From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] separate-debug-info setup hook: strip debug symbols from static libs
Date: Sun, 10 Apr 2022 12:14:19 +0000
Message-ID: <164520.rc846770128@nixpkgs.nixlore.dev>
In-Reply-To: <164520.patch.be2b7ec452e6@nixpkgs.nixlore.dev>
References: <164520@nixpkgs.nixlore.dev> <164520.patch.be2b7ec452e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164520#discussion_r846770128
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
> @@ -16,28 +16,40 @@ _separateDebugInfo() {
> [...]
> -            continue
> +        if isELF "$i"; then
> +
> +            # Extract the Build ID. FIXME: there's probably a cleaner way.
> +            local id="$($READELF -n "$i" | sed 's/.*Build ID: \([0-9a-f]*\).*/\1/; t; d')"
> +            if [ "${#id}" != 40 ]; then
> +                echo "could not find build ID of $i, skipping" >&2
> +                continue

maybe we should strip .so without Build IDs as well, they could be unexpected bloat.
