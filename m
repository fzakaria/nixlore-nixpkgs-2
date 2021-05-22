From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Extend writeShellScript and friends
Date: Sat, 22 May 2021 21:35:02 +0000
Message-ID: <123608.rc637453246@nixpkgs.nixlore.dev>
In-Reply-To: <123608.patch.2a4612165b71@nixpkgs.nixlore.dev>
References: <123608@nixpkgs.nixlore.dev> <123608.patch.2a4612165b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123608#discussion_r637453246
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -1,5 +1,31 @@
> [...]
> +  bash = { 
> +    preamble = "#!${lib.getBin bash}/bin/bash"; 
> +    checkPhase = ''
> +      ${lib.getBin bash}/bin/bash -n $out
> +    '';
> +  };
> +  zsh = { 
> +    preamble = "#!${lib.getBin zsh}/bin/zsh";

Could do

```suggestion
    preamble = "#!${lib.getBin zsh}/${zsh.shellPath}"; 
```

and same with check path below. Indeed could generalize this by creating a function that takes the shell package as an argument.

Hmm, better yet. Maybe it would be possible to put the `write*` functions directly as a passthrough in the derivation? It would be pretty cool if could do something like

```nix
pkgs.zsh.writeProgram "foo" {} ''
  echo hello world
''
```

or

```nix
pkgs.fish.writeProgram "foo" {} ''
  echo hello world
''
```

or even

```nix
pkgs.ghc.writeProgram "foo" {} ''
  main = putStrLn "hello world"
''
```

I kind of like that since it feels more modular, we wouldn't have to put so many new functions in trivial-builders. It would also be possible to more naturally use a specific package (e.g., with overrides) in the creation of the program.
