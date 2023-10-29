From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Sun, 29 Oct 2023 16:24:29 +0000
Message-ID: <260240.rc1375468277@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1371752566@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1371752566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1375468277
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

I tried this earlier but it doesn't work since the $out path it then tries to use is the out of it's own derivation and not the out of the symlinkJoin derivation, there might be a way to override that but I don't know of any, so I would leave it in postBuild for now. As written in the other comment, symlinkJoin doesn't have a installPhase. And I don't know how `passAsFile` works but the env vars are empty if I echo them so it doesn't seem to work.
