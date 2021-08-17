From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: fix OpenCL linkage for 4.x
Date: Tue, 17 Aug 2021 22:24:32 +0000
Message-ID: <134546.c900671440@nixpkgs.nixlore.dev>
In-Reply-To: <134546@nixpkgs.nixlore.dev>
References: <134546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134546#issuecomment-900671440
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this, `opencv` is no longer available on darwin because `error: Package ‘ocl-icd-2.2.10’ in /Users/bob/.cache/nixpkgs-review/pr-134546-1/nixpkgs/pkgs/development/libraries/ocl-icd/default.nix:21 is not supported on ‘x86_64-darwin’, refusing to evaluate.`

You'll have to make the `ocl-icd` entirely conditional so that it doesn't need to be evaluated in the darwin case.
