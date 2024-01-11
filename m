From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS always imports all modules
Date: Thu, 11 Jan 2024 13:08:13 +0000
Message-ID: <137168.c1887130285@nixpkgs.nixlore.dev>
In-Reply-To: <137168@nixpkgs.nixlore.dev>
References: <137168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137168#issuecomment-1887130285
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse While that is a possibility, it is a bit fragile, because it will not take into account new mandatory modules. Usually that leads to an evaluation error, but if not, it could be very bad for your deployment.

To do it properly, I think we should at least identify two sets of modules and separate those in Nixpkgs:
 - "core" modules that are always required, and which you will always want to import
 - "optional" modules that are imported by default when using the traditional entrypoints without "special" arguments such as `baseModules`, but which include everything from postgres to whatever obscure program or whatever.

That way, we put an upper bound on how bad it could get.

To make it work well *in general*, this concept needs more buy-in from the community.

I've done some experimental work which is only used in some tests as of now.

- `nixos.evalModules`, which is meant as a minimal entrypoint, not unlike `eval-config.nix`, but actually minimal by default, and without inheriting legacy complexity. (`nixos` referring to `inputs.nixpkgs.lib.nixos` or `import <nixpkgs/nixos/lib>`)

- `nixosTests.etc` and one or two other tests that only use this new "minimal" infrastructure.

While this works well enough, it is not well known. That's not a problem in itself, but something to be aware of.
Also, as actually using this becomes feasible, we should document it. It's a bit of a chicken and egg problem to not document such experimental-ish things, so this lack of docs in the manual would be really good to start fixing.

The crucial thing that's missing right now, is an actually useful and meaningful `imports` graph. Currently, this graph is hardly a graph, but a very flat one that imports everything from basically the root. This is a local optimum where it is simple, but importing anything but that root is not guaranteed to be complete.
In order to use make effective use of optional modules, they need to have a reasonably complete `imports`, and this should be tested. So one of the ways forward is to start writing NixOS tests in this way. (ie extend `nixos/lib/testing/nodes.nix` to allow use of a different entrypoint and start using that in tests. For this in turn it'd help a lot to make test matrixes easier, because we need both traditional and minimal usages to work - although that's falling to deep into the rabbit hole perhaps? Nonetheless, see https://github.com/NixOS/nixpkgs/pull/176557#issuecomment-1554080211)
To make the testing more effective, it would also help a lot if we could make ofborg aware of a mapping from files to relevant tests. Package-based change detection is not going to trigger the right tests for NixOS, if any at all.

By solving these problems, we have a coherent story for supporting both traditional and minimal use of modules, and we can explain why the small changes we need are useful. For instance, adding traditionally redundant imports currently leads to some resistance and some might even "clean them up".
