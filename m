From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: cudaPackages.cudatoolkit: split outputs
Date: Tue, 21 Jun 2022 13:08:44 +0000
Message-ID: <178439.c1161725768@nixpkgs.nixlore.dev>
In-Reply-To: <178439@nixpkgs.nixlore.dev>
References: <178439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178439#issuecomment-1161725768
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the plan: I could create an intermediate derivation, say `let cudatoolkit-src = ...; in`, which would would only have the `unpackPhase` (same as one in current expression) and an `installPhase` that moves stuff to `$out` verbatim, without any patchelf. Then I'd rewrite `cudatoolkit` to take `src = cudatoolkit-src`, to extract the actual toolchain without nsight, and to apply `autoPatchelf`. Similarly, I can have a separate expression for nsight with `src = cudatoolkit-src`.
This way the `outPath` of `cudatoolkit-src` never really changes, and `cudatoolkit` does not depend on `python2` or `gtk3`

@samuela, thoughts? An overkill? I just want a quick solution to reduce the closure sizes right away, then I'll forget this and get back to redist packages
