From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: expose tunable configuration options for integral generation
Date: Wed, 07 Dec 2022 11:37:12 +0000
Message-ID: <202658.c1340841500@nixpkgs.nixlore.dev>
In-Reply-To: <202658@nixpkgs.nixlore.dev>
References: <202658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202658#issuecomment-1340841500
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I really appreciate your feedback. In this case, however I think this version is the best option forward. I will try to give some context.

> I would highly recommend to start a side project that can fulfill that exact need.

Indeed we have such a side project (https://github.com/markuskowa/NixOS-QChem) and libint originated from there. We are gradually upstreaming stuff suitable for nixpkgs. Libint is a quite basic building block for quantum chemistry, is widely used and works generally well.

> Then you most likely also want to compile with AVX which we are not going to do for a while.

We are doing so in NixOS-QChem by modifying the stdenv for several packages and/or directly passing the AVX options similar to how it is done in [fftw](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/fftw/default.nix#L8).
For `libint` AVX has been advertised and can be enabled in the build system. However, libint completely breaks when doing so. Even SSE2 breaks most builds. Basically no downstream project is using it. Thus, in this specific case vectorisation does not really matter.

> Also those flags are not tested or understood by most maintainers so the package will be less good maintained

That is probably correct. However, this is also quite hard and I've tried to document them. These things have a physical meaning. They are not merely changing something in the build. The reason is, that libint builds in two phases. Phase 1 is the libint generator. Basically a computer algebra system which code-generates many millions of specific cases in the Obara-Saika recursion scheme required to solve molecular integrals. It absolutely hardcodes every single case and there are many, here is some overview: http://www.zhjun-sci.com/software-libreta-os.php. The flags control (via the build system!) how this equation (see link) is solved. There is no easy way around knowing what this equation does and give it reasonable parameters. We simply can not expect this to be understandable by each maintainer in Nix. The build system is basically already doing quantum mechanics. However, they are tested via assertions. There are simply impossible combinations of values and I catch them.

> the package will be less good maintained and in case of breakages likely just marked broken.

Oh, if libint breaks we will certainly notice. Half of our research group indirectly depends on libint and a breakage will have a noticable effect. :) I think its the same for @markuskowa 

> If you need really specific compile flags to that level and granularity that cannot be generalized

It cannot be generalised for reasons explained above. The version we had in nixpkgs previously is suitable for CP2K (also in nixpkgs) but for nearly no other quantum chemistry package. It is not myself who requires this level of granularity, it is simply how quantum chemistry is being built. Currently, I have introduced the `libintPsi4` alias (and other QC could use others, perspectively)
Debian has this problem as well as Fedora. Debian for instance, [builds libint2 in a version suitable](https://packages.debian.org/bullseye/libint2-2) just for [CP2K](https://packages.debian.org/bullseye/cp2k). [Psi4 uses deprecated libint1](https://packages.debian.org/bullseye/psi4), as they cannot have two versions of libint. [MPQC in Debian](https://packages.debian.org/bullseye/mpqc) is stuck with an old version, as this requires libint with yet another set of configuration parameters.

- `eriDeriv` (and `eri2Deriv`, `eri3Deriv`) - Changing one of those values will result in a segfault at runtime for some specific jobs at runtime in Psi4. Increasing those numbers to a higher value will easily make the code generation phase require multiple days to run.
- `eriAm` and the others describe for which cases the Obara-Saika scheme is solved, depending on the values given in `eriDeriv`. Changing one of those numbers will lead to a segfault at runtime for some specific chemical elements. One can increase these values but those are exotic calculations then. Again we would require multiple days of build time.
- `enableOneBody = true` will break CP2K but is required for Psi4
- `enableContracted` completely changes the way molecular integrals are handled and is individual for each package. There is no "one fits all" for this option.
- `cartGaussOrd`, `shGaussOrd`, `eri2PureSh` and `eri3PureSh` are especially insidious. They refer to different conventions how integrals are stored in different quantum chemistry programmes. Changing those will not lead to a runtime crash, compilation error or something like that. Instead the wave function diverges in a non-obvious way and gives subtly wrong or very wrong results, depending on the molecule. An unreactive molecule may become an explosive or vice versa. Who knows.

In conclusion, there is no way to correctly set these parameters without some knowledge of quantum chemistry and what each of the individual programmes utilising libint does in detail, I am afraid.
