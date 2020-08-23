From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPerlPackage: fix patchShebangs when cross-compiling
Date: Sun, 23 Aug 2020 18:56:59 +0000
Message-ID: <95623.c678811068@nixpkgs.nixlore.dev>
In-Reply-To: <95623@nixpkgs.nixlore.dev>
References: <95623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95623#issuecomment-678811068
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Perl cross infrastructure in nixpkgs is based on the [perl-cross project](https://arsv.github.io/perl-cross/) which provides a custom build system and patches to make it possible to cross-compile Perl.

@Ericson2314 
>     1. Quick sanity check, does Perl have an target platform? It's an interpreter not compiler, so I don't think so.
Perl has native ([XS](https://perldoc.perl.org/perlxs.html)) modules, although I know very little about the build process.

>     2. Is the "mini" output only a native perl?
It also contains pure Perl stubs for native modules that are needed at build time.

>     3. If it is just a build platform perl, why don't we use `buildPackages.perl` instead of `perl.mini`?
[miniperl is wrapped](https://github.com/NixOS/nixpkgs/blob/d0677e6d45c4acf9fdd3f09e77f7201794a45a82/pkgs/development/interpreters/perl/default.nix#L156) to add certain directories from the host perl to `PERL5LIB`. It might be possible to use `buildPackages.perl` instead of miniperl, but at the very least the search paths would have to overridden to match miniperl's.

>     4. If it does also have some host platform things, we can use `propgatedNativeBuildInputs` to indicate those host platform things will need to be used with some other build platform things without polluting the `HOST_PATH`.
I'm not sure what this would entail in this case.

@stigtsp
> However on pkgCross, dependencies for `xml_grep` are missing from the shebang.

This is because the cross setup hook uses `$targetOffset` instead of `$hostOffset`. I don't know why this was done nor why this PR broke the existing behavior, but changing it to `$hostOffset` fixes the shebang, and doesn't obviously break any of the packages we have been testing.
