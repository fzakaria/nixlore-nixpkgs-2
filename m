From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Sat, 30 Jan 2021 23:03:48 +0000
Message-ID: <106984.c770294029@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-770294029
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to work out if the versoin of `re2` in the prior version of Bazel in nix included the thread_local code.

It seems that the thread_local was introduced into `re2` in this https://github.com/google/re2/commit/4f5e6c26fd17be44d4e2a42cbdc0abcec3f52f68 commit on 14 Feb 2020, so fairly recent.

I've yet to work out the dependency graph that pulls in `re2` and how to determine the version of `re2` that was in Bazel 3.3.1 to see if it was a version of `re2` prior to this.

I'll have to pause my investigations for now.

Summary of my view of the situation on Darwin
1. Really confusing situation with `bintools-wrapper`. Without the reverted patch to `bintools-wrapper` there is a [linker error](https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-768579076) on macos 1.15.7 (apparently this issue is not seen on macos Big Sur).
2. With the patch to bintools-wrapper in place (or macos Big Sur apparently) the failure to build sits with a `thread_local` declaration in `re2`.
3. Attempting to build with clang7 results in a [linker error with a missing libarclite](https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-768631412).
