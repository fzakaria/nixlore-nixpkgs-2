From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Sun, 29 Oct 2023 19:25:19 +0000
Message-ID: <260240.rc1375498946@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1375483566@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1375483566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1375498946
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

I'm a bit confused.

> every single wordlists collection

The wordlists collection is a single derivation consisting of the list of wordlists the user provides. wordlist1, wordlist2, and wordlist3 are just example substitutes for these. The suggestion about cleaning the list of wordlist derivations is separate from the architectural change.

The only real change here is that we split up the large `symlinkJoin` step into 3 pieces. One for joining the wordlists, one for creating the binaries, and lastly one for the combining these two. We don't need to change how the user should be able to override the list of wordlists.

This is the corresponding diagram for the earlier implementation for reference:

```mermaid
flowchart TD
    wordlists["wordlists package (symlinkJoin)\ncontains binaries injected in postBuild"]
    wordlist1["wordlist 1"]
    wordlist2["wordlist 2"]
    wordlist3["wordlist 3"]

    wordlists --> wordlist1
    wordlists --> wordlist2
    wordlists --> wordlist3
```
