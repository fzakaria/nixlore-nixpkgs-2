From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Sat, 08 Jul 2023 22:20:20 +0000
Message-ID: <240498.c1627530935@nixpkgs.nixlore.dev>
In-Reply-To: <240498@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#issuecomment-1627530935
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, this is huge (no pun intended xD)!

I suppose this PR is to be reviewed later, after you mark it ready? Just a comment before then: it seems like this change deals with aarch64 support, cross-compilation support, and splayed outputs support at once. When we start merging this, it might be easier to merge in smaller chunks? I'd also be wary of exposing `addBuildInputs`&c as attributes: `pipe` looks like a great improvement compositionality-wise, but it's also important that our codebase doesn't end up looking alien to a randomly sampled nixpkgs maintainer. I think this usage of `pipe` is kind of similar to that of the module system's `lib.mkMerge`, which we might be able to move to in time.
