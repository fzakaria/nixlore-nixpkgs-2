From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Mon, 28 Dec 2020 22:45:05 +0000
Message-ID: <107768.c751886787@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751886787
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, mostly unrelated to the issue at hand, having peeked into the build recipe in question here: https://github.com/rb2k/nixpkgs/blob/cc474f0ed49e1e455d0682868eb22a892358361a/pkgs/shells/bash/bash-completion/default.nix#L39
> ...I'd like to understand why it's a problem to "touch network", 

Narrowly, because the build sandbox blocks network access (among other restrictions), and the tests are running in the build sandbox. (This may not be satisfying if you mean it broadly/conceptually... :)

> what's "impure logic" in the ls test case, 

It looks like @jonringer disabled that case in #66599--not sure if he'll remember why.
