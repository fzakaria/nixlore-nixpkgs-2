From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchpatch: add "decoder" argument for gerrit
Date: Mon, 25 Oct 2021 20:28:38 +0000
Message-ID: <133604.rc735940352@nixpkgs.nixlore.dev>
In-Reply-To: <133604.rc735546953@nixpkgs.nixlore.dev>
References: <133604@nixpkgs.nixlore.dev> <133604.rc735546953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133604#discussion_r735940352
X-GitHub-Login: samueldr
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

I assume this was a continuation of your initial inquiriy about making `decode` nullable, right?
