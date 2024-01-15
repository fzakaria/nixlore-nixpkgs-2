From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 15 Jan 2024 15:50:43 +0000
Message-ID: <190129.c1892417516@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1892417516
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raphaelr Thanks!

> /build/source/src/source-build-reference-packages/artifacts/source-build/self/src/src/targetPacks/build-il.sh: line 11: /build/source/src/source-build-reference-packages/artifacts/source-build/self/package-cache/runtime.linux-x64.microsoft.netcore.ilasm/8.0.0-rc.2.23479.6/runtimes/linux-x64/native/ilasm: cannot execute: required file not found

What filesystem would your `/build/` be on?  Both of the machines I've tested on would be using btrfs.  One has nix-daemon using `TMPDIR=/var/tmp` on btrf, because /tmp is on (a smallish) tmpfs.  The other has nix-daemon using default /tmp directly on btrfs.

Also how many processors do each of your machines have?  Mine are 24 and 8, I believe.

Any other non-default configs to nix-daemon or anything you can think that might be relevant?

It does look like a race with patching, because "cannot execute: required file not found" is what I get when I disable patching, and your elf is definitely patched by the time the build failed.
