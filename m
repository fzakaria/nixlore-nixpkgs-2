From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: remove leaveDotGit=true
Date: Mon, 04 Jul 2022 04:52:33 +0000
Message-ID: <180079.c1173344593@nixpkgs.nixlore.dev>
In-Reply-To: <180079@nixpkgs.nixlore.dev>
References: <180079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180079#issuecomment-1173344593
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm starting to think that `nix-build` needs a flag `--check-fodos` which, when building an FOD (Fixed Output Derivation), will ignore any FODOs (FOD Outputs) already in the store unless the *deriver of the FODO* is the FOD being built.  I.e. it is not enough that the FOD's output-hash matches the output-hash of something in the store -- the deriver of the thing in the store must be, exactly, the derivation being built.

And OfBorg and Hydra should run with this flag enabled at all times.

Another way of looking at this is to *not* consider FODs to be ca-derivations.  The hash of the FODO is still verified after building the FOD, but then it is discarded.

This will mean some small amount of re-fetching, but we'll catch situations like the above immediately.

The downside is that changes to `pkgs/build-support/fetch*` would cause a mass-refetch of everything, which is unacceptable.  So there probably needs to be an escape hatch.
