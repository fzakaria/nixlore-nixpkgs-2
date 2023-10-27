From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Fri, 27 Oct 2023 14:45:47 +0000
Message-ID: <260240.rc1374686129@nixpkgs.nixlore.dev>
In-Reply-To: <260240.rc1371752566@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.rc1371752566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1374686129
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

that sounds like a gerate idea, we can just add two extra files containing the derivations with writeShellScript and just do `callPackage` in the package.nix. There is some similar things in nixpkgs already like `pkgs/by-name/wi/windowmaker/dockapps/default.nix`
