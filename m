From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plausible: 1.4.0 -> 1.4.3
Date: Tue, 01 Feb 2022 22:49:49 +0000
Message-ID: <157762.patch.5415e04d34ea@nixpkgs.nixlore.dev>
In-Reply-To: <157762@nixpkgs.nixlore.dev>
References: <157762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157762/commits/5415e04d34ea76e73600f27071c9ad8c9ad5961d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/plausible/analytics/blob/v1.4.3/CHANGELOG.md#unreleased

Also makes the option `services.plausible.releaseCookiePath` mandatory[1]: since Elixir
1.13 the `RELEASE_COOKIE` env-var *must* be set, otherwise the startup
fails[2]. Since we drop `$out/releases/COOKIE` in the `fixupPhase` of
`mixRelease` and Elixir seems to always attempt to generate such a
file[3], I figured it's reasonable to just make it mandatory now.

Closes #155575

[1] https://nixos.org/manual/nixos/stable/options.html#opt-services.plausible.releaseCookiePath
[2] https://github.com/elixir-lang/elixir/commit/f24eb2c1ef3cfb345e9420945c57f276148c0a89 /
    https://github.com/elixir-lang/elixir/issues/11114
[3] https://hexdocs.pm/mix/Mix.Tasks.Release.html, see `:cookie`

(cherry picked from commit e211c94b94f0327958dae20537f43551e3a1a653)
---
 nixos/modules/services/web-apps/plausible.nix |   15 +-
 nixos/tests/plausible.nix                     |    3 +
 pkgs/servers/web-apps/plausible/default.nix   |    4 +-
 pkgs/servers/web-apps/plausible/package.json  |    2 +-
 pkgs/servers/web-apps/plausible/yarn.lock     | 2395 ++++++++---------
 pkgs/servers/web-apps/plausible/yarn.nix      | 1792 ++++++------
 6 files changed, 2050 insertions(+), 2161 deletions(-)

[nixlore: this patch is 357979 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
diff --git a/nixos/tests/plausible.nix b/nixos/tests/plausible.nix
diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
diff --git a/pkgs/servers/web-apps/plausible/package.json b/pkgs/servers/web-apps/plausible/package.json
diff --git a/pkgs/servers/web-apps/plausible/yarn.lock b/pkgs/servers/web-apps/plausible/yarn.lock
diff --git a/pkgs/servers/web-apps/plausible/yarn.nix b/pkgs/servers/web-apps/plausible/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5415e04d34ea76e73600f27071c9ad8c9ad5961d.patch
