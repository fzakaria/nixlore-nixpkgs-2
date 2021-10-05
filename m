From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dbqn, dbqn-native: 2021-10-02 -> 2021-10-05
Date: Tue, 05 Oct 2021 17:11:49 +0000
Message-ID: <140601.c934601698@nixpkgs.nixlore.dev>
In-Reply-To: <140601@nixpkgs.nixlore.dev>
References: <140601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140601#issuecomment-934601698
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Squash the commits.

I don't see why, each commit builds on its own and contains an atomic change, with added context. Doing it this way improves stuff like bisects etc.

> The only thing I am a bit confused is the lib.getLib stuff.
> How this differentiates between host and target?

That's unrelated to that. We use `getLib` to get the `lib` output of `graalvm11-ce` which contains a symlinks to `glibc` etc. Sadly, we need to pass this explicitly atm (<https://github.com/NixOS/nixpkgs/issues/140544#issuecomment-933995717>).

By default, you always receive the pkgsHostTarget version of any derivation via `callPackage` (in our case target is irrelevant of course, since BQN is interpreted). `nativeBuildInputs` will select the `pkgsBuildHost` version explicitly by accessing its `nativeDrv` attribute.
