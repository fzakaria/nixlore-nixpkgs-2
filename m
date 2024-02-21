From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Wed, 21 Feb 2024 00:39:30 +0000
Message-ID: <256230.c1955538502@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1955538502
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage and I just tested this on one of his NixOS hosts. We experimented with optionally enabling the OpenCL and CUDA tests that require access to a coprocessor inside the sandbox:

https://github.com/NixOS/nixpkgs/blob/df30f9ef1c278c50873660b1d9450630363931c5/pkgs/development/python-modules/gpuctypes/default.nix#L15-L17
https://github.com/NixOS/nixpkgs/blob/df30f9ef1c278c50873660b1d9450630363931c5/pkgs/development/python-modules/gpuctypes/default.nix#L92-L98
https://github.com/NixOS/nixpkgs/blob/df30f9ef1c278c50873660b1d9450630363931c5/pkgs/development/python-modules/gpuctypes/default.nix#L80-L86
https://github.com/NixOS/nixpkgs/blob/df30f9ef1c278c50873660b1d9450630363931c5/pkgs/development/python-modules/gpuctypes/default.nix#L100-L112

- [ ] We found a few rough edges that I want to fix before the merge (e.g. I shouldn't require `/dev/video*` to exist for the nvidia stuff)
- [ ] I also noticed I didn't add any documentation or release notes - I'll fix that too.

A few shortcomings remain that I'm aware of and consider minor and out of scope:

- [ ] This a fairly ad hoc scheme oblivious of the "usual" ways people used to use to configure nvidia devices in containers, e.g of the `CUDA_VISIBLE_DEVICES` env variable. This is not a problem, my plan is to just add an integration with CDI (https://github.com/NixOS/nixpkgs/pull/284507) later. I think this won't require changing any of the interfaces
- [ ] The runtime closure computation is... I'm not proud of this implementation. IMO this is OK because (1) we tested the current implementation, (2) I can simplify the implementation in a subsequent PR without changing the interfaces.
- [ ] We're discussing alternative naming schemes for gpu tests in the [#cuda:nixos.org](https://matrix.to/#/%23cuda%3Anixos.org/%24Uf81HxHEutaiFClu7LOCY-FiWg6DkO-KPxSlTP-inWQ?via=someonex.net&via=matrix.org&via=nixos.dev&via=amber.tel) matrix room. We need a convention so that we can build CI around it. The reason I'm not happy with an arbitrary name is that it's beneficial to expose the `nix build`-able "tests" (currently e.g. `gpuChecks.cuda`) and `nix run`-able "tester scripts" (currently e.g. `gpuChecks.cuda.unwrapped`). There are cases where it's easy to write one but not the other. More in the matrix room
- [ ] This doesn't play well with distributed builds yet

**I intend to address the first two items and merge this PR by next Monday. Objections?**
