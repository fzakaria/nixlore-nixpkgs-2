From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect use of -frandom-seed
Date: Fri, 07 Jan 2022 01:54:10 +0000
Message-ID: <153793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153793
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `pkgs/build-support/setup-hooks/reproducible-builds.sh` we add a fixed random seed based on the package out path. However, the GCC manual states that, if -frandom-seed is used, it must be different for each translation unit. I suspect that this is because the seed is added to e.g. anonymous static object code symbol names, so that duplicate static objects in different translation units end up with unique names in the final object code. We are AFAIU breaking this rule by using the same seed for every $CC call in a given package.

We're probably getting away with this because:
- GCC adds enough other unique information to each use site of the random seed to make things work. If GCC is doing this on purpose, its manual should be updated.
- One has to do some very specific and unlikely thing to cause breakage with repeated random seeds, and by sheer luck no one has noticed any breakage in Nixpkgs yet.

FWIW I only noticed this because a colleague ran in to https://github.com/NixOS/nixpkgs/issues/109033 and pointed out the relevant GCC manual section to me.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153793
