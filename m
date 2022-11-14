From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Mon, 14 Nov 2022 02:52:55 +0000
Message-ID: <200914.c1312967315@nixpkgs.nixlore.dev>
In-Reply-To: <200914@nixpkgs.nixlore.dev>
References: <200914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200914#issuecomment-1312967315
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took the liberty of fixing up this PR:
- Commits are split into two, one for the version bump and another for the meson changes
  We could drop the meson changes from this PR and deal with meson in a follow-up PR if it's a blocker on darwin.
- `dvdbinSupport` is a typo, it should be `dvbinSupport`
- `pipewireSupport` shouldn't be guarded by `config.pulseaudio`, just check `stdenv.isLinux` instead.
- Used the `mesonFeatureFlag` implementation from @AndersonTorres as it's more readable.
- Removed the top-level `with lib;` statement as it breaks static analysis.
