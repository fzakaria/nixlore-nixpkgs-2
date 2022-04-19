From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[staging]_linux.stdenv:_gcc=5F10_=E2=86=92_gcc?= =?utf-8?q?=5F11?=
Date: Tue, 19 Apr 2022 01:06:51 +0000
Message-ID: <165732.c1101895261@nixpkgs.nixlore.dev>
In-Reply-To: <165732@nixpkgs.nixlore.dev>
References: <165732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165732#issuecomment-1101895261
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the breakage mostly affects packages from `import ./. { config.cudaSupport = true; config.allowUnfree = true; }`.
What can we do to prevent such breakages in future?

@NixOS/cuda-maintainers are currently running their own infrastructure to build and test cuda-enabled packages, but we only do so post-factum, when the offending changes have already been merged. We also couldn't facilitate building the staging branch so far (we're building master, nixpkgs-unstable, nixos-unstable, and the last release)

I would really like that merging staging into master could be blocked until at least a very basic collection of cuda-enabled packages are guaranteed to build, but I don't know how to approach this?
