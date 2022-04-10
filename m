From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] separate-debug-info setup hook: strip debug symbols from static libs
Date: Sun, 10 Apr 2022 12:46:04 +0000
Message-ID: <164520.rc846774388@nixpkgs.nixlore.dev>
In-Reply-To: <164520.rc846770128@nixpkgs.nixlore.dev>
References: <164520@nixpkgs.nixlore.dev> <164520.rc846770128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164520#discussion_r846774388
X-GitHub-Login: risicle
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

:thinking: Yes, interesting. The more I think about this, the more it feels what we should actually be doing is falling through to allow the regular strip setup hook to do its job afterwards instead of disabling it with `dontStrip`. Because surely after this hook's run all the outputs other than `debug` _are_ safe to strip. Should this setup hook perhaps just concern itself with pulling the debug info out to `debug` and leave the existing stripping mechanisms to continue operating as normal?

Though that would be a bigger change and I'm not confident I'd understand all the ramifications of that.
