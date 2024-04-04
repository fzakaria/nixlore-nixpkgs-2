From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: fix typo
Date: Thu, 04 Apr 2024 07:54:30 +0000
Message-ID: <257183.r1979014914@nixpkgs.nixlore.dev>
In-Reply-To: <257183@nixpkgs.nixlore.dev>
References: <257183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257183#pullrequestreview-1979014914
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Now i am confused. Tinygo fails on all platforms on hydra likely since https://github.com/NixOS/nixpkgs/pull/262346:

* https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.tinygo.x86_64-linux
* https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.tinygo.aarch64-linux
* https://hydra.nixos.org/job/nixpkgs/trunk/tinygo.x86_64-darwin
* https://hydra.nixos.org/job/nixpkgs/trunk/tinygo.aarch64-darwin

They all fail fetching the source, across two version bumps.

ofborg aarch64-linux passes on this PR, but not x86_64-linux, due to a build failure. The installPhase warnings on aarch64-linux indicates that it only passes due to a what i assume is a `set +e` somewhere.

This PR should be good to merge however, since `tinygo-bootstrap-tools` at least seems to build, but tinygo really could use a look over.

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
