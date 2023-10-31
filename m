From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Tue, 31 Oct 2023 12:48:21 +0000
Message-ID: <257100.c1787154536@nixpkgs.nixlore.dev>
In-Reply-To: <257100@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#issuecomment-1787154536
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implemented a few of the suggestions, namely

* comment improvements from @roberth
* dropped the `rec` in `lib/trivial.nix` to spare the `version =` expression.
* dropped the `__`-prefix from the lib overlay's filename.
* dropped the fallback to `lastModified` when generating the version suffix.

Re introducing `lib.trivial.lastModifiedDate`/`lib.trivial.revision` I left a comment above because that'd mean a more significant change to nixpkgs internals that I'd like to discuss first.

As mentioned above, I'll update the documentation about the corner cases of flake's versionSuffix when everything is done (in the default case it behaves the same as when using channel tarballs).
