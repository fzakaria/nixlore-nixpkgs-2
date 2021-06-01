From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin bootstrap-tools bump LLVM to 11
Date: Tue, 01 Jun 2021 20:38:32 +0000
Message-ID: <121055.c852429669@nixpkgs.nixlore.dev>
In-Reply-To: <121055@nixpkgs.nixlore.dev>
References: <121055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121055#issuecomment-852429669
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so the latest force-push is the branch with all the changes bumping from LLVM 9 to 11 for both the Darwin bootstrap-tools and the stdenv.
To generate the bootstrap-tools for the tip of this branch (tag `bs2`) you need to first build an intermediate bootstrap-tools at tag `bs1`.

Commit 7db1708e adds an argument to `make-bootstrap-tools.nix` that can be used to do so. I suppose this isn't useful for hydra, we'll probably have to have it build a bootstrap at `bs1` and upload that somewhere and add a commit changing the url in stdenv?

For development I usually do the following:
```
> git checkout bs1
> nix-build pkgs/stdenv/darwin/make-bootstrap-tools.nix -A build
/nix/store/amq6frjddx18mmycj1ng0kc2r8rk4rbg-stdenv-bootstrap-tools
> git checkout bs2
> nix-build --no-out-link -E 'let np = import <nixpkgs> {}; bts = _: tool: "/nix/store/amq6frjddx18mmycj1ng0kc2r8rk4rbg-stdenv-bootstrap-tools/on-server/" + tool; bootstrapFiles = { bootstrapFiles = np.lib.mapAttrs bts { bzip2 = "bzip2"; cpio = "cpio"; mkdir = "mkdir"; sh = "sh"; tarball = "bootstrap-tools.cpio.bz2"; }; }; cfg = { stdenvStages = args: let args_ = args // bootstrapFiles; in (import pkgs/stdenv/darwin args_).stagesDarwin; }; make-bootstrap-tools = import pkgs/stdenv/darwin/make-bootstrap-tools.nix bootstrapFiles; pkgs = import ./. cfg; in make-bootstrap-tools.build'
/nix/store/lmpwkir5gjwbkcjna30y4rraibwmq1x5-stdenv-bootstrap-tools
```
This relies on two commits since merging the Apple Silicon PR #105026, 2987d66d and 38207735. This may be relevant if we target staging. The latter wasn't present there last I checked.
