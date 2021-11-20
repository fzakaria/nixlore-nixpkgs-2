From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: fix crash, enable debug symbols and clean up
Date: Sat, 20 Nov 2021 22:14:21 +0000
Message-ID: <146784.rc753720417@nixpkgs.nixlore.dev>
In-Reply-To: <146784.patch.8a2be27251d9@nixpkgs.nixlore.dev>
References: <146784@nixpkgs.nixlore.dev> <146784.patch.8a2be27251d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146784#discussion_r753720417
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -322,6 +321,42 @@ buildStdenv.mkDerivation ({
> [...]
> +        local i
> +        while IFS= read -r -d $'\0' i; do
> +            if ! isELF "$i"; then continue; fi
> +
> +            # Extract the Build ID. FIXME: there's probably a cleaner way.
> +            local id="$($READELF -n "$i" | sed 's/.*Build ID: \([0-9a-f]*\).*/\1/; t; d')"
> +            if [[ -z "$id" ]]; then
> +                echo "could not find build ID of $i, skipping" >&2

```suggestion
                echo "Could not find build ID of $i. Skipping." >&2
```
