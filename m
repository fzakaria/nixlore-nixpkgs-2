From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wled: 0.4.4 -> 0.5.0
Date: Sat, 12 Jun 2021 13:10:25 +0000
Message-ID: <126319.c860051538@nixpkgs.nixlore.dev>
In-Reply-To: <126319@nixpkgs.nixlore.dev>
References: <126319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126319#issuecomment-860051538
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I should emphasize the degree to which we take seriously and the efforts we make in nixpkgs to ensure a package's correct operation, _especially_ when we make tweaks to it. In most cases, we attempt to enable a package's tests in the build procedure, and any updates made to a package will trigger all depending packages to _themselves_ be rebuilt and run _their_ tests, which generally reveals true incompatibilities pretty quickly.

In fact, most users of Nix use it because they find things like pypi/pip to be too unreliable and Nix gives them guarantees about the correctness of the installed state of the package they requested that they don't otherwise get from other tools (e.g. pip does not run tests on the target system that might result in weirdness). More often than not, we're usually the ones reporting to upstream authors that they have subtle version incompatibilities that they didn't know about.

This is not cowboy stuff we're doing, though it might look like it sometimes.
