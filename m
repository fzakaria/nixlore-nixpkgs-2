From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchpatch: add "decoder" argument for gerrit
Date: Mon, 25 Oct 2021 12:25:39 +0000
Message-ID: <133604.rc735546953@nixpkgs.nixlore.dev>
In-Reply-To: <133604.patch.06dfd3415b30@nixpkgs.nixlore.dev>
References: <133604@nixpkgs.nixlore.dev> <133604.patch.06dfd3415b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133604#discussion_r735546953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -22,6 +31,16 @@ fetchurl ({
> [...]
> +    ${decode} < "$out" > "$tmpfile"
> +    if [ ! -s "$tmpfile" ]; then
> +        echo "Failed to decode patch with command \"${decode}\"" >&2
> +        echo "Fetched file was:" >&2
> +        cat "$out" >&2
> +        exit 1
> +    fi
> +    mv "$tmpfile" "$out"

```suggestion
    ${lib.optionalString decode != null ''
    ${decode} < "$out" > "$tmpfile"
    if [ ! -s "$tmpfile" ]; then
        echo "Failed to decode patch with command \"${decode}\"" >&2
        echo "Fetched file was:" >&2
        cat "$out" >&2
        exit 1
    fi
    mv "$tmpfile" "$out"
    ''}
```
