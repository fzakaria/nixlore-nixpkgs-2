From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue for `llvmPackages_15` changes
Date: Sat, 28 Jan 2023 19:08:39 +0000
Message-ID: <213033.c1407465985@nixpkgs.nixlore.dev>
In-Reply-To: <213033@nixpkgs.nixlore.dev>
References: <213033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213033#issuecomment-1407465985
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Et7f3 I think, for now, I'm planning to focus on doing what I can to help bump `llvmPackages_latest` and then to update `llvmPackages_git`.

I'm still gathering my notes to update the OP with but off the top of my head, for darwin:
  - I didn't _really_ get to the bottom of the three test failures, detailed in [this commit](https://github.com/NixOS/nixpkgs/pull/194634/commits/eafb8fbd3215f0fe6b1d4a0360a9c4f761677179)
    + [one](https://github.com/NixOS/nixpkgs/pull/194634/commits/eafb8fbd3215f0fe6b1d4a0360a9c4f761677179#diff-e92a428f0a6f1217859727cec3f31212bd0bb5dbac461b87c30f52ebc513a8d6R157-R169), [two](https://github.com/NixOS/nixpkgs/pull/194634/commits/eafb8fbd3215f0fe6b1d4a0360a9c4f761677179#diff-e92a428f0a6f1217859727cec3f31212bd0bb5dbac461b87c30f52ebc513a8d6R171-R200), [three](https://github.com/NixOS/nixpkgs/pull/194634/commits/eafb8fbd3215f0fe6b1d4a0360a9c4f761677179#diff-e92a428f0a6f1217859727cec3f31212bd0bb5dbac461b87c30f52ebc513a8d6R202-R204)
    + for the first one it probably makes sense to dig deeper into if/why the JIT test that links against `roundevenf` succeeds on `aarch64-darwin` (is the test actually running on `aarch64-darwin`? if so, where does that symbol come from, `libSystem`? is this an artifact of us seemingly using system frameworks – the second issue – on `aarch64-darwin`? etc)
    + the second one is pretty spooky (and the commit message linked above has more details about how to reproduce it) and probably involves digging into the `aarch64-darwin` stdenv and the build steps for `DarwinTools` to figure out why the system framework is getting linked
    + I haven't looked into the third one at all but verifying that that test case fails outside the sandbox too is probably a good place to start
  - Actually using the `llvmPackages_15` stdenv (as part of [this test script](https://gist.github.com/rrbutani/32db35ba9fe0f2183aab3d8f8410ce89) – note that `aarch64-darwin` and `x86_64-darwin` are commented out there in `systems`) leads to cycle errors on darwin
    + I don't have a good understanding of _why_; it seems like our stdenv gets used for some bootstrapping things, creating a cycle but it's not apparent to me why that doesn't affect the default (LLVM based) darwin stdenv
  - I wanted to maybe try enabling the tests for other packages in the set (`libcxx` and `clang` to start with)
    + this isn't strictly a darwin task but I'm sure we'll end up needing to spend time figuring out darwin/linux/etc specific fails as part of this 😃

If any of the above things sound interesting to you, let me know; I can update the OP accordingly and try to provide some more context.

None of the above are high priority or anything though; if there's something else you're interested in working on (i.e. getting cross-compiling LLVM to work in more configurations, experimenting with ways to share package definitions between the `llvmPackages_*` sets, etc) definitely feel free to pursue that instead!
