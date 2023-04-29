From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radianWrapper: Explicitly set R_HOME and always have R in buildInputs
Date: Sat, 29 Apr 2023 12:12:19 +0000
Message-ID: <226447.rc1181070765@nixpkgs.nixlore.dev>
In-Reply-To: <226447.rc1181012727@nixpkgs.nixlore.dev>
References: <226447@nixpkgs.nixlore.dev> <226447.rc1181012727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226447#discussion_r1181070765
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-radian.nix b/pkgs/development/r-modules/wrapper-radian.nix
> @@ -12,8 +12,7 @@ runCommand (radian.name + "-wrapper") {
>    preferLocalBuild = true;
>    allowSubstitutes = false;
>  
> -  buildInputs = [ radian ] ++ recommendedPackages ++ packages
> -    ++ lib.optional wrapR R;
> +  buildInputs = [ R radian ] ++ recommendedPackages ++ packages;

Hmm, packages seem to be broken now and they were working before when R was part of buildInputs:

```
❯ nix shell --impure --expr 'with import ./. {}; radianWrapper.override {packages = with rPackages; [ggplot2];}'  -c radian
R version 4.2.3 (2023-03-15) -- "Shortstop Beagle"
Platform: x86_64-pc-linux-gnu (64-bit)

r$> library(ggplot2)
Error in library(ggplot2) : there is no package called ‘ggplot2’
```

I don't understand why though, `R_LIBS_SITE` is still being set.
