From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.24.0 -> 0.25.0
Date: Thu, 13 May 2021 21:51:32 +0000
Message-ID: <122770.c840855947@nixpkgs.nixlore.dev>
In-Reply-To: <122770@nixpkgs.nixlore.dev>
References: <122770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122770#issuecomment-840855947
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update! This compiles and runs fine for me.

For the license suggestion, the license of sequoia is gpl2Plus.

A couple of remarks, but you don't have to tackle them at all if you don't want to, I think the PR is fine to merge as is, and we can figure out these things later:

- The Makefile was hidden after the v0.25 release, to indicate that we [should not use it](https://gitlab.com/sequoia-pgp/sequoia/-/commit/58025f5a0390c137fe972d2940c4bea1941ab055), and instead use Cargo directly. I think this should simplify the expression too.
- The manpages for `sq` are [there](https://gitlab.com/sequoia-pgp/sequoia/-/tree/sq/v0.25.0/sq/man-sq) but the Makefile simply doesn't install them. It could be nice to have them. I'm not sure what's the difference between the `man-sq`, `man-sq-net`, `man-sq-autocrypt`, and `man-sq-net-autocrypt` directories are.

---

Result of `nix-review pr 122770` [1](https://github.com/Mic92/nix-review)

  2 package were built:
- sequoia (python38Packages.sequoia)
  - python39Packages.sequoia (python38Packages.sequoia)
