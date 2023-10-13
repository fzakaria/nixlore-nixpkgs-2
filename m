From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Fri, 13 Oct 2023 17:30:50 +0000
Message-ID: <259070.c1761899889@nixpkgs.nixlore.dev>
In-Reply-To: <259070@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#issuecomment-1761899889
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm struggling to understand how the hardening flags work with fortran.

Yeah I was too.

> Do gfortan calls still go through cc-wrapper.sh

Yes looks like it :)

> Can we tell at the right point if a particular invocation is for fortran and remove incompatible flags there?

Maybe. I think at this point it's a matter of seeing which is the least-ugly option.

Then there is of course the `hardening_unsupported_flags`/`cc.hardeningUnsupportedFlags` mechanism already present for doing flag filtering, which could surely be repurposed for this.
