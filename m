From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: 1.7.3 -> 1.8.0
Date: Sun, 04 Sep 2022 15:37:14 +0000
Message-ID: <189656.c1236366183@nixpkgs.nixlore.dev>
In-Reply-To: <189656@nixpkgs.nixlore.dev>
References: <189656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189656#issuecomment-1236366183
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun 04 Sep 2022, Rik Huijzer wrote:
> 
> Thanks for working on this, @wentasah! Much appreciated. I'm currently running binaries from Julia by just downloading them and running those. I did it by adding a symlink for `/lib64/ld-linux-x86-64.so.2` on my system, see https://discourse.nixos.org/t/making-lib64-ld-linux-x86-64-so-2-available/19679/3 for details. I say this for people who run into this issue later and want to run Julia but do not have the right binary available. It's still good to get it in nixpkgs!

I have said this before, but it is worth repeating. This hack is *not* compatible with the general philosophy of NixOS and can break both Julia and other software in unexpected ways. My personal position is that if you have to resort to these kinds of hacks, perhaps one should consider not running NixOS and resort to a “standard” Linux distribution and install Nix? Alternatively, run Julia in a VM with a different distribution on NixOS.

> > I only get the following warning from time to time when using Pkg:
> 
> I'm running with that error for months already. Everything works fine. The risk is probably that sophisticated attackers could alter code sent from the package servers. We probably need to teach [`NetworkOptions.jl`](https://github.com/JuliaLang/NetworkOptions.jl) where the certificates are on NixOS or symlink the certificates to one of the paths that `NetworkOptions.jl` knows.

The current code [1] looks safe to me at a glance. If I am correct, Julia simply falls back on using a certificate that is shipped with the installation. Thus the fear of an attacker is unwarranted.

[1]: https://github.com/JuliaLang/NetworkOptions.jl/blob/4d3df6445bbca0556a7a9f2abb0e48ba7d774f5a/src/ca_roots.jl
