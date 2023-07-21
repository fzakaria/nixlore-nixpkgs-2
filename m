From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 21 Jul 2023 13:57:26 +0000
Message-ID: <177272.c1645634488@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-1645634488
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if this PR managed to fix https://github.com/NixOS/ofborg/issues/580, but maybe that's out of scope.

Currently when a package erroneously has `meta.platforms = [ lib.platforms.linux ];`, `nix-build pkgs/top-level/release.nix -A foo` does nothing because the package is not detected as supported on the current platform.

I'm not sure how we fix this but the simplest seems to make `packagePlatforms` in `pkgs/top-level/release-lib.nix` trigger the basic meta typecheck somehow.
