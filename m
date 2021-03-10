From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.datadog: fix evaluation
Date: Wed, 10 Mar 2021 16:26:24 +0000
Message-ID: <115760.c795689009@nixpkgs.nixlore.dev>
In-Reply-To: <115760@nixpkgs.nixlore.dev>
References: <115760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115760#issuecomment-795689009
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought evaluation for master was broken based on this PR title which is not the case. This PR at most fixes the build of datadog, not the evaluation which is critically for anyone working on nixpkgs.

It does prevent `python27Packages.datadog` and `nixops` from evaluation to a derivation albeit `nix-env` and `hydra` have workarounds for evaluation failures due to `assert` and `throw`.

Hair splitting aside, `nixops` being broken on `nixos-unstable` is somewhat critical as it is a package used by a lot of people.
