From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Tue, 14 Jun 2022 17:48:03 +0000
Message-ID: <176892.rc897124131@nixpkgs.nixlore.dev>
In-Reply-To: <176892.patch.33f762eecab4@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.patch.33f762eecab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r897124131
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
> @@ -1,91 +1,31 @@
> [...]
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
>  
> -  postConfigure = ''
> -    cp ${bootcompiler} bootcompiler/bootcompiler.jar
> +  installPhase = ''
> +    install -D opi/emacs/oz $out/bin/oz
> +  '' + lib.optionalString installDesktop ''
> +    cp -r distrib/share/ $out/share

The only thing this wrapper should do is to wrap the executable with an emacs, propagating all other files without changes. I recommend using something like

```nix
symlinkJoin {
  inherit (mozart2-unwrapped) name pname version meta;
  paths = [ mozart2-unwrapped ];
  nativeBuildInputs = [ makeWrapper ];
  postBuild = ''
    wrapProgram ...
  '';
}
```
