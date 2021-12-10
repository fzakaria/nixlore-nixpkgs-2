From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-emulators/kitty: Fix ShellCheck lints
Date: Fri, 10 Dec 2021 00:23:58 +0000
Message-ID: <148947.c990441268@nixpkgs.nixlore.dev>
In-Reply-To: <148947@nixpkgs.nixlore.dev>
References: <148947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148947#issuecomment-990441268
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't whoever bumps ShellCheck also fix the lints as part of the PR? That way the code is simpler. It just couples the ShellCheck update to the linting, which seems natural.

In theory, sure. In practice, no. Depends entirely on how many fixes (and rebuilds) are needed. Likely this check will just end up being disabled selectively or outright unless it can be introduced in way that isn't going to cause potential problems in the future.

Also `shellcheck` isn't a isolated package, it's part of a package set (`haskellPackages`) that gets bumped every week or two as a separate workflow on the `haskell-updates` branch. Adding `shellcheck` as a dependency everywhere will eventually disrupt that workflow due to to many rebuilds, etc.
