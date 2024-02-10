From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Sat, 10 Feb 2024 21:53:00 +0000
Message-ID: <254801.c1937222182@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1937222182
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My script also pulls the list of "Supported FreeBSD releases" from the [FreeBSD Security page](https://www.freebsd.org/security/) and includes that in the `versions.json` under each version's `supported` field, so it should not be hard to programmatically look for things like "newest supported version".

Note that supported branches only include `stable` (working towards the next minor release, e.g. `stable/14` is currently an intermediate between 14.0 and 14.1) and `releng` (security and regression fixes applied on a minor release).

Most of our testing has been on `release/14.0.0`, a tag which should never change and does not include security patches, but I have confirmed that `releng/14.0` compiles and you can boot into a real system using our [nixbsd repository](https://github.com/nixos-bsd/nixbsd).

This PR currently defaults to `release/14.0.0` but another version can be selected with:
* a nixpkgs config option (`freebsdBranch`)
* an environment variable on impure builds (`NIXPKGS_FREEBSD_BRANCH`)
* building a package for a specific version (e.g. `pkgs.freebsd."stable/14".sys`)

I would support switching the default to `releng/14.0` because any updates tend to Just Work™. Changes in stable branches often break builds and would make responding to security incidents a pain.

Unfortunately, any update will cause a mass rebuild without both ca-derivations and a fair amount of work to remove version numbers from packages.


I would also be willing to support this platform, the port is a huge project and I have been contributing to it for a few months.
