From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Dlang update
Date: Mon, 08 Mar 2021 17:39:37 +0000
Message-ID: <115265.c792939651@nixpkgs.nixlore.dev>
In-Reply-To: <115265@nixpkgs.nixlore.dev>
References: <115265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115265#issuecomment-792939651
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PetarKirov Yes I like the idea of compiler independent packages too but ideally the upstream build processes should figure out by themselves what compiler is available.
As you mentioned that is not the case for all projects so we need to provide that detection logic for ourselves as done by @ralph-amissah and that should be generalized to be used by all derivations.

Btw. good to see the increased interest on dlang on Nix.
I started to improve upon the available derivations back then out of pure idealism. I liked D and I liked the idea behind Nix and wanted to have a stable easy to setup D environment with Nix.
What I still miss is a production ready Nix for Windows too but that is a different topic.
I actually want to point out that I don't have much of a use for D nor Nix currently and that's also the reason why the packages are not fixed in time.

So I highly appreciate the help from others, especially people who actually use it.
The problem with the compiler derivations was always that they quite easily break because of the complex test suits.
This was the case this time too. Fixing it by just removing the test cases is not really a proper solution but currently I am not willing to put much effort into understanding and fixing the problem at the root.
I used to do that but it is tremendously time consuming.
First one has to understand the problem. Most of the time it's some speciality introduced because of how Nix works. Then a fix can be found which sometimes involves changes in upstream D projects.
All of that is quite complex because one has to understand two totally unrelated and big projects and in the end you are often alone because no one from the D world is much into Nix and the other way around.

The last problem with the automated gdb tests in the dmd test suite are just one example of that. Currently I don't want to spent my time on investing why gdb is not working for those tests anymore.
It's probably because of some changes in a newer version of gdb which is now used by Nixpkgs master. (I should probably ping some gdb maintainers from Nix who might know about that problem)

I often thought if it would not have been better if I would have never enabled the test suite checking because I would have saved myself a lot of time and trouble down the road.
The build process would also be much much faster.

So what I want to point out is that if in the future nobody is around to be able to fix things properly, there is always the possibility to just remove those failing test cases or entirely deactivate the checking phase of the derivation.
Then most of the time it's only a matter of changing to new versions which support the same compiler frontend.
