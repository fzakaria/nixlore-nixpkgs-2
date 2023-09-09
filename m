From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxHook: Fix cross compilation
Date: Sat, 09 Sep 2023 18:10:44 +0000
Message-ID: <249157.rc1320621282@nixpkgs.nixlore.dev>
In-Reply-To: <249157.patch.a3916398458f@nixpkgs.nixlore.dev>
References: <249157@nixpkgs.nixlore.dev> <249157.patch.a3916398458f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249157#discussion_r1320621282
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -221,9 +221,9 @@ in {
> [...]
>    };
>  
> -  sphinxHook = callPackage ({ makePythonHook, sphinx, installShellFiles }:
> +  sphinxHook = callPackage ({ makePythonHook, buildPackages, installShellFiles }:
>      makePythonHook {
>        name = "python${python.pythonVersion}-sphinx-hook";
> -      propagatedBuildInputs = [ sphinx installShellFiles ];
> +      propagatedBuildInputs = [ buildPackages.sphinx installShellFiles ];

```
$ nixDiff "python311Packages.beautifulsoup4"
- /nix/store/ppf8gh8ync78x5h4yms6qmchmmwk7wci-python3.11-beautifulsoup4-4.12.2.drv:{out}
+ /nix/store/iyjp684sdhgwb1g6qbfbqjfrl9jgmi25-python3.11-beautifulsoup4-4.12.2.drv:{out}
• The input derivation named `python3.11-sphinx-hook` differs
  - /nix/store/0lwm7xy371z33qksx36kvipcra95r5p3-python3.11-sphinx-hook.drv:{out}
  + /nix/store/q7vljpzdxcrsm82in7c6ya7jxshk1cf2-python3.11-sphinx-hook.drv:{out}
  • The set of input derivation names do not match:
      - python3.11-sphinx-5.3.0
      + python3.10-sphinx-5.3.0
  • The environments do not match:
      propagatedBuildInputs=''
      /nix/store/36dwajhn8fl6n5mam2kdqx6fx2fibqiw-python3.11-sphinx-5.3.0/nix/store/0rfrksr3p3vxl9calc003x7l1ka9qpkh-python3.10-sphinx-5.3.0 /nix/store/bv95azmp1g6ksp2wl35kxkjlbqj48hz3-install-shell-files
  ''
• Skipping environment comparison
```

```suggestion
      propagatedBuildInputs = [ pythonForBuild.sphinx installShellFiles ];
```

buildPackages is the top-level package set and top-level sphinx is for python310, the other hooks also use pythonForBuild.

remember to remove buildPackages, pythonForBuild is already in the scope from the top let.

After this you can retarget the pr to master.
