From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-emulators/kitty: Fix ShellCheck lints
Date: Sun, 12 Dec 2021 14:02:13 +0000
Message-ID: <148947.c991903833@nixpkgs.nixlore.dev>
In-Reply-To: <148947@nixpkgs.nixlore.dev>
References: <148947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148947#issuecomment-991903833
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we start doing this everywhere, we'll effectively require the Haskell toolchain including GHC (which is btw the largest package in e.g. my system closure with ~1.5G) in the build-closure for each package. Also, I fully agree with @zowoq, this will cause even more rebuilds:

> Adding shellcheck as a dependency everywhere will eventually disrupt that workflow due to to many rebuilds, etc.

I don't really understand why this shouldn't be part of a review/CI process. In theory, we'll only need to check this once when a PR is filed with the build scripts, right?
