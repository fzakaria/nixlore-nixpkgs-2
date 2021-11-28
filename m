From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] haskellPackages: improve LLVM handling for GHC
Date: Sun, 28 Nov 2021 09:48:32 +0000
Message-ID: <147260.c981054895@nixpkgs.nixlore.dev>
In-Reply-To: <147260@nixpkgs.nixlore.dev>
References: <147260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147260#issuecomment-981054895
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq Seems like we [used to delete the version constraint on `ShellCheck`](https://github.com/NixOS/nixpkgs/commit/f3f84855e8fa9b190a14f49c5c6db9e816e72c10#diff-761c52eee41fac26653a0540d5ce647485105ab241ecdd5aeda45bfb5c6311c1R38) coming from stackage. This was deleted in a later cleanup trimming down the sed expression.

Not having the latest version of something due to stackage is an annoyance with most packages that are “user facing”, so shellcheck, pandoc, xmonad etc. This should get better when we switch to stackage nightly again, but is an inherent flaw of our packaging approach.

Since we do have the latest version of every package available, there should be nothing stopping us from using them for the top level packages (except for XMonad which is a bit tricky) with a bit of manual effort.
