From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Sun, 29 Oct 2023 17:59:17 +0000
Message-ID: <260240.rc1375483145@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1371752566@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1371752566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1375483145
X-GitHub-Login: Janik-Haag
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

I get where you coming from with putting binary outputs in to symlinkJoin postBuild being hacky. But you are loosing at the design suggestion you made. 
So `wordlists package (symlinkJoin)` would be a package including wordlists or would that be the current wordlists package we have? 
`binaries (wrapping wordlist collection dir)` this would be binaries interacting with wordlists like the current `wordlists` and `wordlists_path` ones? 
What is `wordlist collection (symlinkJoin)` supposed to be?
