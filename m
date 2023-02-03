From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-cli: Install shell completion files
Date: Fri, 03 Feb 2023 19:27:30 +0000
Message-ID: <214386.rc1096193413@nixpkgs.nixlore.dev>
In-Reply-To: <214386.patch.617158eaf6ad@nixpkgs.nixlore.dev>
References: <214386@nixpkgs.nixlore.dev> <214386.patch.617158eaf6ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214386#discussion_r1096193413
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-cli/default.nix b/pkgs/development/embedded/arduino/arduino-cli/default.nix
> @@ -46,7 +59,9 @@ if stdenv.isLinux then
>  
>      extraInstallCommands = ''
>        mv $out/bin/$name $out/bin/arduino-cli
> +      cp -r ${pkg.outPath}/share $out/share
>      '';
> +    passthru.pureGoPkg = pkg;

```suggestion
    passthru.pureGoPkg = pkg;
```
Why is it here?
