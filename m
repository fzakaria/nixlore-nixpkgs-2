From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchpatch: add "decoder" argument for gerrit
Date: Tue, 15 Nov 2022 12:39:47 +0000
Message-ID: <133604.rc1022739187@nixpkgs.nixlore.dev>
In-Reply-To: <133604.rc735926918@nixpkgs.nixlore.dev>
References: <133604@nixpkgs.nixlore.dev> <133604.rc735926918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133604#discussion_r1022739187
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -22,6 +31,16 @@ fetchurl ({
>        echo "error: Fetched patch file '$out' is empty!" 1>&2
>        exit 1
>      fi
> +
> +    ${decode} < "$out" > "$tmpfile"
> +    if [ ! -s "$tmpfile" ]; then
> +        echo "Failed to decode patch with command \"${decode}\"" >&2

Done.  (I changed the shell string to be single quotes to avoid escaping.)
