From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/containers: move to settings model for containersConf
Date: Mon, 05 Apr 2021 20:04:42 +0000
Message-ID: <118409.c813618824@nixpkgs.nixlore.dev>
In-Reply-To: <118409@nixpkgs.nixlore.dev>
References: <118409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118409#issuecomment-813618824
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess what I mean is wherever such a test would be run

Not really a short answer to this ...
____
`ofborg` and Hydra run on completely separate infra.
___
`nixos/tests` (e.g [`nixos/tests/podman.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/podman.nix)) will run on hydra ([nixos.tests.podman](https://hydra.nixos.org/jobset/nixos/trunk-combined/jobs-tab?filter=nixos.tests.podman)) as it builds changes on the git branches (`master`/`release-20.09`) but unless someone is checking it somehow (manually or scripted) likely no one will notice if it starts failing.

Adding that test to a release jobset will block a channel (e.g `nixos-unstable`) from progressing unless the test passes. (`podman` doesn't have this set)
https://github.com/NixOS/nixpkgs/blob/83c63225fedbc5151e6487b4fe15c0968140c4cf/nixos/release-combined.nix#L66
https://github.com/NixOS/nixpkgs/blob/83c63225fedbc5151e6487b4fe15c0968140c4cf/nixos/release-combined.nix#L135
___
The test can be run in PRs via a comment: `@ofborg test podman`.

Adding the test to a package(s) via `passthru.tests` would run the tests automatically on ofborg when that package is modified in a PR [if the commit message is formatted correctly.](https://github.com/NixOS/ofborg#automatic-building) (`passthru.tests` doesn't work with modules which is why I ran the test manually for this PR)
https://github.com/NixOS/nixpkgs/blob/34bc549bfc31ff64a922af52e8c552aad9c655a4/pkgs/applications/virtualization/podman/default.nix#L77
https://github.com/NixOS/nixpkgs/blob/34bc549bfc31ff64a922af52e8c552aad9c655a4/pkgs/applications/virtualization/runc/default.nix#L55
____
One GPU instance could be made to:
- check PRs (ofborg): catches some problems before they're merged but doesn't handle separate PRs that may have conflicting changes.
  (There have been some discussions about implementing `bors` or something similar which would help with this but that may be a while off yet.)
- check git branches (hydra): would catch all problems but only after they've been merged, so you may end needing to fix things that should have been addressed in the original PR(s).
___
The `staging->staging-next->master` workflow also complicates testing. `ofborg` may not work with `staging` PRs (times out because something on the branch causes a mass rebuild). `staging-next` (which is built on Hydra) is usually merged to master when it's considered to be sufficiently stable and has built/tested the majority of packages (but it may still break stuff)
____
Hardware specific tests would need some way to define which machines support running the tests. Hydra does have some method(s?) of assigning builds/tests to specific hardware but I don't know if it could be made to handle this use case. AFAIK tests on `ofborg` doesn't support anything except restricting which platform they run on e.g. `aarch64-linux`/`x86_64-linux`/both.
___
Depending on how much effort you want to invest in this the easier option may be just pinning your nixpkgs branch and running your own tests before you update.
