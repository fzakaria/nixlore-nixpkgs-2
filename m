From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 01 Feb 2021 13:57:28 +0000
Message-ID: <105439.c770875343@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-770875343
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That example isn't running with the exact same version of nixpkgs as this PR, but it appears to demonstrate that both clang6 and clang7 from nixpkgs can handle thread_local.

This probably means that somewhere inside the bazel build, there are still some calls to the platform tools (xcrun somewhere?) instead of the nix provided clang, I guess. 

> Maybe we should just try bring the change to xcode_locator.m into this PR. I think it will resolve the issues and we can ask @divanorama to do the same in the Bazel 4.0.0 PR.

Agreed. This should be the next step. I'll streamline the changes and incorporate them into this PR... 

I also have upgraded the build JDK used from 8 to 11; thinking that there's no good reason to build with a different JDK than what is used as the run JDK. Any objections if I also include this in this PR? (note, openjdk 8 is EOL in about a year anyways)
