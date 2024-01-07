From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Sun, 07 Jan 2024 13:56:37 +0000
Message-ID: <167670.c1880066916@nixpkgs.nixlore.dev>
In-Reply-To: <167670@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#issuecomment-1880066916
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really, really like this idea and would like to use it in practice! However, there are some minor inconsistencies across the docs; e.g. `mkCheckpointBuild` is mentioned in the doc:

https://github.com/NixOS/nixpkgs/blob/d6b045fcc3d2eb036e16b04b1127f1457eb242d7/doc/build-helpers/special/checkpoint-build.section.md#L34-L36

But the actual command is `mkCheckpointedBuild` with an `ed`.

In fact, all other functions in this PR are in the form of `*CheckpointBuild*` without the `ed`, so I think we might as well trade the `mkCheckpointedBuild` name in favor of `mkCheckpointBuild` for a uniformed look (and link `mkCheckpointedBuild` to `mkCheckpointBuild` with a `lib.warn "deprecated"`, although [currently there is no usage of this in nixpkgs](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+mkCheckpointedBuild&type=code)). Is that okay? If so, I can make a PR!

**Update:** I made [a draft here](https://github.com/bryango/nixpkgs/commit/74502637fc6fa1b55d9f34ec2f78020b56fbb487), along with [other cosmetic changes](https://github.com/NixOS/nixpkgs/compare/master...bryango:nixpkgs:checkpoint-build-polish).
