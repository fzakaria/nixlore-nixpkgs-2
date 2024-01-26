From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Fri, 26 Jan 2024 18:06:45 +0000
Message-ID: <257535.c1912473732@nixpkgs.nixlore.dev>
In-Reply-To: <257535@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#issuecomment-1912473732
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to know the root cause though of the failure on non-NixOS machine, that's not normal.

Agree. But I confirmed this behavior on 2 non-NixOS machines already. It's currently a blocker for our team, since we depend on running the test driver, passing arguments to it in non-interactive mode.

@RaitoBezarius, I should've noted that **driverInteractive** works just fine on non-NixOS: `nix run github:alexoundos/minimal-nixos-test-flake?rev=ecaf8ebcf3eb4b457744a501c279ee858f77a93d#checks.x86_64-linux.dummy-test.driverInteractive --no-interactive`. _But such mode still opens up a qemu window which is not desirable (same behavior was before PR too)._
