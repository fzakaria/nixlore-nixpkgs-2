From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seatd: honor systemdSupport attr
Date: Mon, 28 Mar 2022 19:23:55 +0000
Message-ID: <160967.c1081048417@nixpkgs.nixlore.dev>
In-Reply-To: <160967@nixpkgs.nixlore.dev>
References: <160967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160967#issuecomment-1081048417
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, seatd-0.6.4 also improved the meson feature detection, so I was able to rewrite the `mesonFlags` to make them no longer dependent on the `systemdSupport` variable.  The new seatd is able to figure out the correct flags simply from what's visble in the build environment (`buildInputs`) when you pass `-Dauto_features=auto`.

I assume that this arrangement is preferred for nixpkgs.

The one option that has to be set manually is `-Dlibseat-builtin=enabled`.  I think that allows the old pre-libseat behavior for sway, where you could make `bin/sway` setuid-root and it would `fork()` itself into two processes, one of which does the job of `seatd`.  If I understand correctly, that code was basically moved into libseat (which sway links against) but guarded by `-Dlibseat-builtin` which defaults to `disabled`.  I think the whole motivation for libseat was to not have a codebase as large as sway be setuid-root.  This isn't a concern for nixpkgs since it never marks anything setuid-root.  I don't know about NixOS though.

In any case, the `-Dlibseat-builtin=enabled` setting predates my commit -- it was added in d5bcba77a36f7266ee234fabddb6f828c681363c, so I made sure not to disturb it.
