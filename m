From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Sun, 29 Oct 2023 18:00:25 +0000
Message-ID: <260240.rc1375483566@nixpkgs.nixlore.dev>
In-Reply-To: <260240.patch.5897ae609173@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.patch.5897ae609173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1375483566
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

I wrote this in a response in one of the outdated threads, but I think it regards more than the initial discussion, so I thought I'd rather make a new thread.

I've had another look at this. Introducing binaries in the middle of a `symlinkJoin` feels like a hack that circumvents the purpose of `symlinkJoin`.

I think the canonical way would've been to let the original binaries be standalone tools that takes their input via normal methods like args, envvars or stdin, and then rather wrap the program to fix its inputs. Or at least somehow build the tools in standalone derivations that depend on the lists as input.

How about a design that looks more like this?

```mermaid
flowchart TD
    wordlists["wordlists package (symlinkJoin)"]
    binaries["binaries (wrapping wordlist collection dir)"]
    symlinkedWordlists["wordlist collection (symlinkJoin)"]
    wordlist1["wordlist 1"]
    wordlist2["wordlist 2"]
    wordlist3["wordlist 3"]

    wordlists --> binaries
    wordlists --> symlinkedWordlists
    binaries --> symlinkedWordlists
    symlinkedWordlists --> wordlist1
    symlinkedWordlists --> wordlist2
    symlinkedWordlists --> wordlist3
```

This would resolve several of the comments that are currently "unfixable" due to the weird use of `symlinkJoin`
