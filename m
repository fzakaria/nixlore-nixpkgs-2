From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Mon, 29 Mar 2021 20:13:35 +0000
Message-ID: <112928.c809680651@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-809680651
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@baloo You got that right, yeah. `stimulusGenerator` generates a series of random inputs which are meant to be fed to the foot VTE parser for profiling purposes. Then an intermediate version of foot is compiled (with just the VTE parser so we don't need wayland) and that is fed with the inputs and generates profiling data.

That is then in turn used to compile the actual output binary.

I also need to correct myself, I checked again and the build is *actually reproducible* as well: I can reproduce the exact same foot as our hydra produced by using `nix-build --check -A foot` on two different x86_64-linux machines.

The upshot from this is: if we *could* track down the entropy in gcc's build we could have a reproducible gcc build which has PGO (unless I'm missing something). This is however probably quite the task, I wonder if upstream has some interest in this as well?
