From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-supergenpass: use resholvePackage
Date: Mon, 07 Feb 2022 18:21:48 +0000
Message-ID: <157236.c1031776487@nixpkgs.nixlore.dev>
In-Reply-To: <157236@nixpkgs.nixlore.dev>
References: <157236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157236#issuecomment-1031776487
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... I'm failing to see the advantage over wrapProgram justifying the additional complexity.

This cuts to the heart of the matter. This would probably be more intuitive if you were converting it (chicken-and-egg problem...), but:
1. You're absolutely right: at a specific version, resholve and a wrapper that specifies all dependencies are roughly equivalent. Asterisks:
    - Shell can be weird; there are edge cases where a wrapper can handle something resholve can't and vice-versa.
    - resholve can also fix some related things, such as absolute FHS paths, that would entail pre-patching with a wrapper.
2. resholve blocks the build when something is missing.
    - This is _most_ helpful on initial packaging.
    - It's less helpful if someone's already manually found all of the dependencies (this is rare; bash-supergenpass is on a very short list of packages that resholve didn't discover missing dependencies in) and the project is ~complete.
    - But it does help protect against unspecified dependencies sneaking in with version bumps.
    - Here's an example of what this looks like when I comment out a dependency and invoke: https://user-images.githubusercontent.com/2548365/152845763-a4979375-acf4-447b-9ec2-3f3e0165757f.png

        Here's cleaned-up plaintext if the screenshot isn't fit for purpose:```console
        $ git diff
        diff --git a/pkgs/tools/security/bash-supergenpass/default.nix b/pkgs/tools/security/bash-supergenpass/default.nix
        index 56db15be559..c03c4ccbaed 100644
        --- a/pkgs/tools/security/bash-supergenpass/default.nix
        +++ b/pkgs/tools/security/bash-supergenpass/default.nix
        @@ -30,7 +30,7 @@ resholvePackage {
               inputs = [
                 coreutils
                 openssl
        -        gnugrep
        +        # gnugrep
               ];
             };
           };

        $ nix-build -A bash-supergenpass
        warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
        this derivation will be built:
          /nix/store/gzy60xvlnw0p8brqikrdadljf9bka3zn-bash-supergenpass-unstable-2020-02-03.drv
        building '/nix/store/gzy60xvlnw0p8brqikrdadljf9bka3zn-bash-supergenpass-unstable-2020-02-03.drv'...
        unpacking sources
        unpacking source archive /nix/store/4r7hcka523c5z2qxk3ly99x1b9iqn227-source
        source root is source
        patching sources
        configuring
        no configure script, doing nothing
        building
        no Makefile, doing nothing
        installing
        post-installation fixup
        [resholve context] : changing directory to /nix/store/mvxjs67ciz8vf8q37klcmfbydbqd5m6f-bash-supergenpass-unstable-2020-02-03
        [resholve context] RESHOLVE_LORE=/nix/store/ghnkp4ixlsdwfiqm4xpmkklj0lrrv119-more-binlore
        [resholve context] RESHOLVE_INPUTS=/nix/store/2hfc8dk1g3bsms4l4xf620x7ynslvq3k-coreutils-9.0/bin:/nix/store/wih7p8yp6mi1d96ffrbbvsw6jdzigmm6-openssl-1.1.1m-bin/bin
        [resholve context] RESHOLVE_INTERPRETER=/nix/store/z6rd8wq02azalrlm2m5k08iy53klg624-bash-5.1-p12/bin/bash
        [resholve context] /nix/store/abp1iz0kzjn3jfilcillkkkc170zx85n-resholve-0.6.9/bin/resholve --overwrite bin/supergenpass
                valid=$(echo "${hash:0:$length}" | egrep '^[[:lower:]]' | egrep '.[[:upper:]]' | egrep '.[[:digit:]]')
                                                   ^~~~~
        /nix/store/mvxjs67ciz8vf8q37klcmfbydbqd5m6f-bash-supergenpass-unstable-2020-02-03/bin/supergenpass:27: Couldn't resolve command 'egrep'
        error: builder for '/nix/store/gzy60xvlnw0p8brqikrdadljf9bka3zn-bash-supergenpass-unstable-2020-02-03.drv' failed with exit code 3
        ```
> Fyi, I'd say [this package being a simple example of the use of resholve](https://github.com/NixOS/nixpkgs/blob/21e7625d6854a95d1ecb4e463a7f1e52513ad7b4/pkgs/development/misc/resholve/README.md?plain=1#L32-L33) would be a good enough motivation.

😊 It would definitely make a good example. (But I'd prefer getting to yes on fundamentals--I don't want you to feel saddled with zero-value complexity. :)
