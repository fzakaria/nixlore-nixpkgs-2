From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: support foo-over-udp encapsulation
Date: Fri, 01 Oct 2021 19:07:25 +0000
Message-ID: <133486.r769296468@nixpkgs.nixlore.dev>
In-Reply-To: <133486@nixpkgs.nixlore.dev>
References: <133486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133486#pullrequestreview-769296468
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

To run tests:
```
nix build github:pennae/nixpkgs/fou#nixosTests.networking.scripted.fou -L
nix build github:pennae/nixpkgs/fou#nixosTests.networking.networkd.fou -L
nix build github:pennae/nixpkgs/fou#nixosTests.networking.scripted.sit -L
nix build github:pennae/nixpkgs/fou#nixosTests.networking.networkd.sit -L
```

Interactive tests which allow for inspection and interactively running the test script.
```
nix-build nixos/tests/networking.nix --arg networkd false -A fou.driverInteractive
```

Tests pass. Change is additive and only changes other settings when utilized.

Release

Reviewed-by: tomberek <tomberek@users.noreply.github.com>
