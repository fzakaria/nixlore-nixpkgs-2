From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cg3: init at version 1.3.7
Date: Tue, 23 Aug 2022 13:21:56 +0000
Message-ID: <188011.c1224069850@nixpkgs.nixlore.dev>
In-Reply-To: <188011@nixpkgs.nixlore.dev>
References: <188011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188011#issuecomment-1224069850
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Congrats on the first PR :)

> What kind of tests are expected here? Should I just add some basic functionality, sanity-checking stuff?

If the package includes unit tests or other post-compile checks, they should be run in "checkPhase".
Additionally if there's a way to run a very simple sanity check after installation, it may be added to `passthru.tests` - check the repo for usage examples. It should be completely repeatable, minimal and offline though.

> Should I add release notes? (Is this a "new module" since it's a new package?)

Not for simple packages. That's not needed. Modules are used for configuring nixos systems - they're different than packages.

> Is there a simple way to test on the other architectures when I'm on a Linux machine? :)

ofborg should run those for you if available https://github.com/NixOS/nixpkgs/pull/188011/checks?check_run_id=7973278975
Otherwise you can for example ping `NixOS/darwin-maintainers` group if you'd like someone to validate macos.
