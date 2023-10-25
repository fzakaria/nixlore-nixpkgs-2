From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Wed, 25 Oct 2023 13:20:13 +0000
Message-ID: <260240.rc1371752566@nixpkgs.nixlore.dev>
In-Reply-To: <260240.patch.5897ae609173@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.patch.5897ae609173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1371752566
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

I think it would be easier to read and edit these scripts if they weren't in the middle of a build lifetime phase. This could be achieved without introducing more derivations using `passAsFile`, like the suggestion below.

I've added a few other edits, notably changed the phase to `installPhase` and used `printf`.

However, since we're using `symlinkJoin` anyway, it might be worthwile to create proper files with [`writeShellApplication`](https://ryantm.github.io/nixpkgs/builders/trivial-builders/#trivial-builder-writeShellApplication), and make the comments into usage messages that can be reached with `-h | --help`. What do you think?

```suggestion
  # A command to show the location of the links.
  wordlists = ''
    #!${runtimeShell}
    ${tree}/bin/tree ${placeholder "out"}/share/wordlists
  '';

  # A handy command for easy access to the wordlists.
  # e.g.: `cat "$(wordlists_path)/rockyou.txt"`, or `ls "$(wordlists_path)/dirbuster"`
  wordlists_path = ''
    #!${runtimeShell}
    printf "${placeholder "out"}/share/wordlists\n"
  '';

  passAsFile = [ "wordlists" "wordlists_path" ];

  installPhase = ''
    runHook preInstall

    install -Dm555 $wordlistsPath $out/bin/wordlists
    install -Dm555 $wordlists_pathPath $out/bin/wordlists_path

    runHook postInstall
  '';
```
