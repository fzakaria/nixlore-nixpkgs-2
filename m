From: "ralph-amissah" <ralph-amissah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc: 1.24.0 -> 1.25.1 update (fixes broken) ldc and enable dub to build with alternative D compilers #115028
Date: Fri, 05 Mar 2021 02:32:18 +0000
Message-ID: <115133.c791101291@nixpkgs.nixlore.dev>
In-Reply-To: <115133@nixpkgs.nixlore.dev>
References: <115133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115133#issuecomment-791101291
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know either. Clearly dmd's build needs fixing. 
We need the likes of @lionello and @ThomasMader
Thomas Mader has been a proponent of using Nix with D from before Nix* really had entered my consciousness  and Lio knows lots about D on Nix, (he must to do what he has done). There is also @Marler of rund fame. Ideally these three and others interested in D should agree the direction to take. I am sure there are others I do not know, (my interest has been narrow, I love my NixOS environment experience, and have my project that I wish to work on (without sacrificing being able to use NixOS)). I do not know Nix in a way that would allow me to continue the work on building D compilers using Nix in the way they have or even contribute particularly meaningfully and hope they continue to use D on Nix and do the heavy lifting ... it seems more manpower is needed just to keep things up to date based on the work already done. (that said, I am chuffed that the little dub default.nix fix might help any other D project on Nix, wonderful, I should have thought to complain sooner!).

There soon will be 3 D compilers with different strengths ... ideally any one could be chosen, and such flexibility should be preserved, but perhaps there should be a default. Though not much of an issue now I believe D libraries may need to be built by the same compiler as the calling program for it to build, which has implications for the storing of binaries for reuse. Which of the 3 should be the Nix default, there are arguments for each:
- dmd is reference and very fast in its compilation, good also for scripting; 
- ldc produces cleaner faster binaries (than dmd) and has been this way for a while, it targets more architectures (llvm)
- gdc/gcc will produce cleaner faster binaries (than dmd), and targets more architectures (gcc) ... it has been behind current dmd
**My vote at least for the time being is for ldc as current default, to be reviewed in light of gcc once that is in full flight.**
While on the subject Lio has dub2nix somewhere on github, hmm, ok it is here: https://github.com/lionello/dub2nix but it is not in nixpkgs and it should probably be at very least to make it more easily discoverable, I happened to be told of it by adisbladis on irc.freenode #nixos (or would not have thought to have looked for that specific name) ... dub2nix has also recently been discussed on the general D forum, so how to copy Lio and request that he adds it.

To the specific question at hand, matching the pattern I have a suggestion to use the dcompiler sequence currently in dub that I have pushed to branch D-lang-other at https://github.com/ralph-amissah/nixpkgs essentially:

for Literate:
```
- { lib, stdenv, fetchgit, dmd, dub }:
+ { lib, stdenv, fetchgit, ldc, dcompiler ? ldc, dub }:
```
and
```
- buildInputs = [ dmd dub ];
+ buildInputs = [ dcompiler dub ];
```

and for sambamba:
```
- { lib, stdenv, fetchFromGitHub, python3, which, dmd, ldc, zlib }:
+ { lib, stdenv, fetchFromGitHub, python3, which, ldc, dcompiler ? ldc, zlib }:
```
and
```
- nativeBuildInputs = [ which python3 dmd ldc ];
+ nativeBuildInputs = [ which python3 dcompiler ];
```

but I do not know whether this is the right or best way, or even as yet fully comprehend the implications of this choice for the future. Those who do, please chime in!

DMD in Nixpkgs needs to be updated, it is broken, that needs to be flagged ... an issue report should be filed
