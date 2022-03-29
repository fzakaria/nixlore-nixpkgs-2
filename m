From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Elixir and Erlang RELEASE_COOKIE: let's reach consensus on what to do to fix the current mess
Date: Tue, 29 Mar 2022 11:19:57 +0000
Message-ID: <166229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166229
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Some Context

Since Elixir 1.13, the absence of a release cookie at startup leads to a failure in the `mix-release`-generated start script. We've been hit pretty badly by this issue for the Pleroma package

First, @Kloenk approched this by injecting a random cookie to the service start script in https://github.com/NixOS/nixpkgs/pull/149368 via a systemd-provided env variable.

While it did fix the Pleroma service startup, it did not fix the situation for the interactive binaries such as `pleroma_ctl`. Trying to fix that issue, I opened https://github.com/NixOS/nixpkgs/pull/164398, which wraps all the `$out/bin` binaries with the previously mentioned release cookie env variable containing a dummy release-cookie.

Sadly, this PR broke some existing setups which led @yu-re-ka to open https://github.com/NixOS/nixpkgs/pull/164965 .

At this point, @yu-re-ka, @Kloenk and me started to discuss how to fix this once and for all on Matrix. During this discussion, we realized that most of the single-node beam packages are likely to suffer from the same issue. We agreed the proper fix shouldn't live in the `pleroma` derivation but rather in the `mix-release` routine in charge of generating the startup scripts.

# Status Quo

How could we solve this unfortunate situation?

I personally can see 3 options:

1. Leave everything as it is and assume the leaf package to correctly set `RELEASE_COOKIE`. In that case, we probably should write some documentation about it and streamline the wrapper introduced at https://github.com/NixOS/nixpkgs/pull/149368.
1. Patch the [`mix-release` script generator](https://sourcegraph.com/github.com/elixir-lang/elixir/-/blob/lib/mix/lib/mix/tasks/release.init.ex?L102) to use a static cookie. We'd first generate a static release cookie in the Nix store and then patch the script generator to set `RELEASE_COOKIE` to this static value. In practice, it would mean we'd stop deleting the statically generated release cookie in the [`mix-release` `postFixup` script](https://github.com/NixOS/nixpkgs/blob/e705e589507d0d8fb225613e0d45d1a5bba223fe/pkgs/development/beam-modules/mix-release.nix#L103). This would solve this release cookie issue **for the single node deployments**. Of course, we'd provide a way to override this and set a custom cookie in case of a multi-node deployment.
1. Patch the [`mix-release` script generator](https://sourcegraph.com/github.com/elixir-lang/elixir/-/blob/lib/mix/lib/mix/tasks/release.init.ex?L102) to use a cookie situated at runtime's `$(PWD)/cookie` instead of something located in the `$RELEASE_ROOT`, ie. in the release Nix store path.



I'd be personally in favor of moving forward [^1] with the solution 2. I'd assume that if a user is advanced-enough to setup a multi-node Erlang cluster, they are advanced enough to override the static dummy cookie in their Nix config to something sensible.

I don't like the idea of leaving things as they are (ie. solution 1): we'll know for sure that any binary produced by `beamPackages.mixRelease` will fail at startup **unless** it gets patched.

Dear @NixOS/beam maintainers, what do you think? Do you see any option besides the ones listed above? Which one do you personally favor? Why?

Cc: @yu-re-ka @Kloenk @happysalada @NixOS/beam 

[^1]: Meaning: I'm up to implement that if we all agree it's the way to go.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166229
