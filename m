From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Sun, 29 Oct 2023 18:08:19 +0000
Message-ID: <260240.rc1375487552@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1375483566@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1375483566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1375487552
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    nmap
> +    rockyou
> +    seclists
> +    wfuzz
> +  ]
> +}:
> +
> +symlinkJoin rec {

> So wordlists package (symlinkJoin) would be a package including wordlists or would that be the current wordlists package we have?

This would be the equivalent of the current wordlists package we already have, consisting of the `symlinkJoin` of the binaries derivation and the "wordlist collection" derivation

> binaries (wrapping wordlist collection dir) this would be binaries interacting with wordlists like the current wordlists and wordlists_path ones?

Correct. And this derivation will use the "wordlist collection" as its input, so it can refer to it without needing to refer to the `$out` of its own derivation.

> What is wordlist collection (symlinkJoin) supposed to be?

This is a derivation created with `symlinkJoin` which only contains the combination of the wordlists, no binaries and nothing else. The binaries derivation will be able to refer to this derivation as its input.
