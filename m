From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhall-json, dhall-lsp-server, dhall-yaml: unmark as broken
Date: Wed, 13 Jan 2021 00:11:43 +0000
Message-ID: <109126.c759117252@nixpkgs.nixlore.dev>
In-Reply-To: <109126@nixpkgs.nixlore.dev>
References: <109126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109126#issuecomment-759117252
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dhall-yaml fails to build on macOS; does this mean it should still be "broken" (even though it builds on NixOS)?

A lot of people that contribute to Nixpkgs don't have access to a MacOSX machine to test on, so a lot of changes are made without even seeing how they affect OSX.

If `dhall-yaml` just completely doesn't support MacOSX, then the "correct" solution is to add it to the `unsupported-platforms` section in `configuration-hackage2nix.yaml`.

However, I don't think `dhall-yaml` is necessarily platform specific, so I imagine that it shouldn't be too difficult to get it to build on MacOSX.  I'd suggest not doing anything specific for this problem in this PR, and just let an interested OSX user dig into why this isn't building.

Also, if you've tried building it on OSX, maybe you could post the build log with the error you're seeing?  If it is not something nixpkgs specific, it may make sense to report it upstream.
