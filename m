From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Rust sysroot
Date: Fri, 10 Feb 2023 14:41:58 +0000
Message-ID: <215408.c1425902836@nixpkgs.nixlore.dev>
In-Reply-To: <215408@nixpkgs.nixlore.dev>
References: <215408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215408#issuecomment-1425902836
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is getting into https://github.com/NixOS/rfcs/pull/109/files, but basically I feel that maintainer scripts that are better sandboxed are more reliable.

I see. (Was there anything in particular that made you mention this? e.g. the current update script in-tree isn't necessarily *bad*...)

> The update script I envision today *wouldn't* do IFD, but it *would* call `crate2nix` inside a derivation (`crate2nix-tools.generatedCargoNix ...`). It would then copy the result of that into Nixpkgs. This ensures as much of process is pure/reproduciable as possible. Does that make sense?

To be clear, by mentioning IFD I was also envisioning just replacing that process by doing whatever to generate the expression and then just vendoring it.
