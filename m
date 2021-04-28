From: "rikhuijzer" <rikhuijzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 28 Apr 2021 16:25:48 +0000
Message-ID: <117881.c828593804@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-828593804
X-GitHub-Login: rikhuijzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just been experimenting with https://git.sr.ht/~ninjin/nixpkgs/log/julia-bin for Julia 1.6 and must say that it is a **massive** improvement over a `buildFHSUserEnv` that many people are using. For example, I've put a `buildFHSUserEnv` at https://github.com/rikhuijzer/julia-nixos. The build by ninjin:

- fixes CTRL+C crashing Julia completely when using `LiveServer.serve` or `Revise.entr` (https://github.com/timholy/Revise.jl/issues/602).
- fixes precompilation error for Cairo (https://github.com/JuliaGraphics/Cairo.jl/issues/336).

So, I'm definitely a proponent of adding the bin derivation for Julia 1.6 to nixpkgs. Also because Julia developers are advised to only support the [latest Julia release](https://discourse.julialang.org/t/compatibility-with-previous-versions-of-julia-how-much-makes-sense-for-a-new-package/59920/3) which is 1.6 and missing from nixpkgs currently.

EDIT: Nevermind. I already found an issue on Linux. With Gadfly:
EDIT2: The issue is probably something else, because my old setup is now broken too (https://github.com/GiovineItalia/Gadfly.jl/issues/1535).
