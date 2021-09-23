From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hedgedoc: 1.8.2 -> 1.9.0, fixes CVE-2021-39175
Date: Thu, 23 Sep 2021 22:06:18 +0000
Message-ID: <139238.patch.4eb0a2b3cbb7@nixpkgs.nixlore.dev>
In-Reply-To: <139238@nixpkgs.nixlore.dev>
References: <139238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139238/commits/4eb0a2b3cbb7f94114364680100129e7b4920bfb
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/hedgedoc/hedgedoc/releases/tag/1.9.0

As documented in the Nix expression, I unfortunately had to patch
`yarn.lock` manually (the `yarn.nix` result isn't affected by this). By
adding a `git+https`-prefix to
`midi "https://github.com/paulrosen/MIDI.js.git#abcjs"` in the lock-file
I ensured that `yarn` actually uses the `MIDI.js` from the offline-cache
from `yarn2nix` rather than trying to download a tarball from GitHub.

Also, this release contains a fix for CVE-2021-39175 which doesn't seem
to be backported to 1.8. To quote NVD[1]:

> In versions prior to 1.9.0, an unauthenticated attacker can inject
> arbitrary JavaScript into the speaker-notes of the slide-mode feature
> by embedding an iframe hosting the malicious code into the slides or by
> embedding the HedgeDoc instance into another page.

Even though it "only" has a medium rating by NVD (6.1), this seems
rather problematic to me (also, GitHub rates this as "High"), so it's
actually a candidate for a backport.

[1] https://nvd.nist.gov/vuln/detail/CVE-2021-39175

(cherry picked from commit 0a10c17c8d01e5f9fefa3d6dbb7802a3cbce7e23)
---
 pkgs/servers/web-apps/hedgedoc/default.nix  |   20 +-
 pkgs/servers/web-apps/hedgedoc/package.json |   56 +-
 pkgs/servers/web-apps/hedgedoc/yarn.lock    | 4961 ++++++++++---------
 pkgs/servers/web-apps/hedgedoc/yarn.nix     | 3914 ++++++++-------
 4 files changed, 4518 insertions(+), 4433 deletions(-)

[nixlore: this patch is 651733 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
diff --git a/pkgs/servers/web-apps/hedgedoc/package.json b/pkgs/servers/web-apps/hedgedoc/package.json
diff --git a/pkgs/servers/web-apps/hedgedoc/yarn.lock b/pkgs/servers/web-apps/hedgedoc/yarn.lock
diff --git a/pkgs/servers/web-apps/hedgedoc/yarn.nix b/pkgs/servers/web-apps/hedgedoc/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4eb0a2b3cbb7f94114364680100129e7b4920bfb.patch
