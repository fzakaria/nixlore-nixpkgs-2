From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 30 Mar 2023 18:08:40 +0000
Message-ID: <223664.c1490717526@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1490717526
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> merging something that breaks JAX

JAX has been failing on master for quite some time now, last time I checked was 2 days ago: https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/3696

It's just that I was hoping this PR would fix jax as well. My hypothesis is that it didn't because we use `cudatoolkit.cc`. I couldn't verify this, because I still needed to somehow keep bintools and cc together for bazel

> perhaps we should target staging for a change this far-reaching?

Actually, unless one sets `cudaSupport = true`, there aren't that many rebuilds:
- 18 packages failed to build:
- 94 packages built:

...but maybe I just got too accustomed to cuda changes triggering rebuilds of the entire universe?

> I like the idea of preemptively avoiding footguns entirely,

I'm absolutely with you on this one. Only that in this case I feel we'd have to touch some internals of Nix, which would likely mean creating a new footgun

> What do you think would be required to unf#ck jax?

Again, I apologize for the language (although I had rather got it out and apologized, than kept it).
I think we need to vendor all of its dependencies. And all dependencies of tensorflow. And those of pytorch.
Everything jax and tf got in their WORKSPACEs, and everything pytorch got in submodules.
We need to vendor them, and we need to force our builds to use our vendored dependencies.
That almost certainly means working with upstream and hoping they accept our changes, because right now it's almost impossible to re-gain the control that their bazels and setup.py's take
