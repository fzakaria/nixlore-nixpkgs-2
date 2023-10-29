From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Sun, 29 Oct 2023 17:30:30 +0000
Message-ID: <260240.rc1375478886@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1371752566@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1371752566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1375478886
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    # Create a handy command for easy access to the wordlists.
> +    # e.g.: `cat "$(wordlists_path)/rockyou.txt"`, or `ls "$(wordlists_path)/dirbuster"`
> +    cat >> $out/bin/wordlists_path << __EOF__
> +    #!${runtimeShell}
> +    echo $out/share/wordlists
> +    __EOF__
> +    chmod +x $out/bin/wordlists_path
> +  '';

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
