From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 13.2 fails to start
Date: Sat, 03 Jun 2023 14:30:22 +0000
Message-ID: <211117.c1574987406@nixpkgs.nixlore.dev>
In-Reply-To: <211117@nixpkgs.nixlore.dev>
References: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117#issuecomment-1574987406
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Replacing the entry point with this works:
> 
> ```nix
> pkgs.writeScript "mathematica" ''
>   #!/usr/bin/env bash
>   rm ~/.Mathematica/Autoload/PacletManager/Configuration/FrontEnd/init_${version}.0.m
>   exec ${lib.getBin mathematica}/bin/mathematica "$@"
> ''
> ```
> 
> It removes the auto-generated file without resetting the rest of the config.
> 
> No further modifications required. My best guess is that Nix store paths or some other Nix magic cause Mathematica to generate invalid Wolfram Language code somewhere - but the init file itself appears to be valid and opening and executing it manually works just fine.

Yes, this works. However, I believe this is similar to `-clean` in effect: not the most desirable behavior.
