From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Sun, 22 Oct 2023 10:54:38 +0000
Message-ID: <260240.rc1367882773@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1367739228@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1367739228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1367882773
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    __EOF__
> +    chmod +x $out/bin/wordlists
> +
> +    # Create a handy command for easy access to the wordlists.
> +    # e.g.: `cat "$(wordlists_path)/rockyou.txt"`, or `ls "$(wordlists_path)/dirbuster"`
> +    cat >> $out/bin/wordlists_path << __EOF__
> +    #!${runtimeShell}
> +    echo $out/share/wordlists

When using printf the string has a `%` at the end and I don't know why. Also I would assume that every environment has some form of coreutils, for example if you use nixos they are installed no matter what since we use them in the initrd and most shells like zsh have echo builtin anywyas, so I would just leave it as is if it's not a blocker for you.
