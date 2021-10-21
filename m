From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-vis: Disable library profiling
Date: Thu, 21 Oct 2021 10:35:35 +0000
Message-ID: <142425.c948479037@nixpkgs.nixlore.dev>
In-Reply-To: <142425@nixpkgs.nixlore.dev>
References: <142425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142425#issuecomment-948479037
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, it doesn't have a binary, I misunderstood. I'm against using `propagatedBuildInputs` because that means relying on nixpkgs' build environment and setup hook architecture — applications using `ghc-vis` won't work outside of a `nix-shell`.

The correct way forward is probably sadly patching in an absolute path at build time (e. g. using a patch file in nixpkgs and `substituteAll` to inject the path to the `dot` binary) or convincing upstream to add the ability to pass a path at configure time somehow (preprocessor flags?).
