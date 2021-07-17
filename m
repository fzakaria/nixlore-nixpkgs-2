From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Sat, 17 Jul 2021 10:55:03 +0000
Message-ID: <128749.c881876594@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-881876594
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> The algorithm you are describing is effectively import-from-derivation.

It is not. Evaluation for the (large number of) fetcher calls happens inside the sandbox thanks to recursive Nix. I've clarified the original comment.

> It is not a good idea to implement it this way because this would force a nix eval process to download all node packages just to evaluate nixpkgs.

To the rest of Nixpkgs, a recursive Nix `fetchNodeModules` appears and performs like any other single derivation. Thanks to recursive Nix, the expensive parts are moved into the sandbox, where it can run later, in parallel and remotely.

> This is slow and takes a lot of disk space and moves computational work from builder to evaluator (bad for how Nix CIs currently work).
> Correct me if I am wrong.

Hercules CI has solved the user experience around import-from-derivation. It doesn't have such an evaluation bottleneck and it's clear when its evaluator is waiting for IFD. IFD is still sequential as of today, but that's not a problem in practice, unless you're building at the scale of Nixpkgs.
