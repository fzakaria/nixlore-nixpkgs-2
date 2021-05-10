From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Mix2nix support
Date: Mon, 10 May 2021 03:50:49 +0000
Message-ID: <122415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122415
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

this is just a support PR for https://github.com/NixOS/nixpkgs/pull/121555
The only reason I'm doing this PR is to make it clearer what files have been changed.

Here is what I did here
- nixpkgs-fmt
- bring back the old build-mix 
- cleaned up a couple of environment variables in build-mix
- Fixed the buildRebar3 not working with cowboy telemetry.
the current rebar3 bootstrap will symlink dependencies to `_build/default/lib`. However during compilation of `cowboy_telemetry`, it tries to compile the `ranch` dependency. Even if it is already compiled and symlinked to the correct location. Looking at the documentationn for `rebar3` it looks like the `_checkouts` directory should be used instead of the `_build` directory
https://rebar3.readme.io/docs/dependencies#checkout-dependencies
I'm not 100% sure that this should be the correct behavior, however it seems to be what the doc says.

What is left after this fix
- correctly symlink dependencies in mix-release. It's probably just a matter of invoking the mix-bootstrap.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122415
base-commit: a8dc2d594b276335d57568c449fb5e92297fde24
