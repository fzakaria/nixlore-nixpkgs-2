From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Mon, 03 Aug 2026 14:51:10 +0000
Message-ID: <205690.c5167932115@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-5167932115
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had some spare time and I've spent some of it trying to uplift a bunch of low-level / bootstrap-adjacent packages to use both `__structuredAttrs` and `strictDeps`. I've opened a couple dozen invididual PRs based on my https://github.com/SFrijters/nixpkgs/tree/lowlevel-structuredattrs branch (somewhat tested - cf. PRs for the tests performed) - if anyone cares to review and/or merge any of them that would be appreciated. Basically [any of my recent ones that have all the red labels](https://github.com/NixOS/nixpkgs/pulls/SFrijters) :)

Most of them appear to be fairly trivial, as would be expected since I've managed to build complete system configurations with `strictDepsByDefault` / `structuredAttrsByDefault` enabled and the simple PRs just explicitly set the same options for individual packages.

My new branch https://github.com/SFrijters/nixpkgs/tree/lowlevel-structuredattrs-phase2 is currently being extended and tested. I want to see how close I can get to `nixpkgs.hello` having the same closure whether or not `strictDepsByDefault` / `structuredAttrsByDefault` are enabled on the instance of nixpkgs before I get bored or frustrated. I'm not quite sure how minimal-bootstrap fits into this though.
