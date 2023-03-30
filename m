From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 30 Mar 2023 18:50:14 +0000
Message-ID: <223664.c1490771288@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1490771288
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> JAX has been failing on master for quite some time now, last time I checked was 2 days ago: https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/3696
It's just that I was hoping this PR would fix jax as well. My hypothesis is that it didn't because we use cudatoolkit.cc. I couldn't verify this, because I still needed to somehow keep bintools and cc together for bazel

ah yes, those failures are a PITA! However, they should be fixed by https://github.com/NixOS/nixpkgs/pull/219778 which i'm hoping to get merged tomorrow. Maybe that will fix JAX 🤞

> I'm absolutely with you on this one. Only that in this case I feel we'd have to touch some internals of Nix, which would likely mean creating a new footgun

Mmm gotcha, I didn't realize this would require Nix-internals meddling...

> Again, I apologize for the language (although I had rather got it out and apologized, than kept it).
I think we need to vendor all of its dependencies. And all dependencies of tensorflow. And those of pytorch.
Everything jax and tf got in their WORKSPACEs, and everything pytorch got in submodules.
We need to vendor them, and we need to force our builds to use our vendored dependencies.
That almost certainly means working with upstream and hoping they accept our changes, because right now it's almost impossible to re-gain the control that their bazels and setup.py's take

Oh no apologies necessary -- i thought it was funny! Yeah, this would be an ideal scenario... Perhaps one day we can get there haha
