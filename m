From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Sun, 22 Jan 2023 20:25:09 +0000
Message-ID: <197478.c1399598029@nixpkgs.nixlore.dev>
In-Reply-To: <197478@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#issuecomment-1399598029
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Forgot to exclude a file from your tree? :)

Oh lmao, a careless `git add` of something for a different PR. Thanks.

> What was the issue? Sorry, haven't had time to look into this.

It's alright. After the rebase to get the updates other people contributed, the tests are failing. I believe this is the relevant output:

```
error: no input files specified. See llvm-profdata merge -help
error: failed to merge profile data: process didn't exit successfully: `/nix/store/36wl38al1d4k0762d5d78xj3h8wl3ygw-llvm-14.0.6/bin/llvm-profdata merge -sparse -f /build/.tmpWy15FV -o /build/.tmpfw0DD9/target/llvm-cov-target/.tmpfw0DD9.profdata` (exit status: 1)
```

The string "failed to merge profile data" comes from `cargo-llvm-cov` itself, I think the lack of input files has to do with the `/build/.tmpWy15FV` directory specifically. Not exactly sure how to get a look in there while testing in the sandbox, though. What's weird is that `cargo test` after setting up a shell in the project itself works fine.
