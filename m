From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin doesn't support separateDebugInfo (a fact which is also undocumented)
Date: Sat, 03 Dec 2022 16:57:25 +0000
Message-ID: <203380.c1336197890@nixpkgs.nixlore.dev>
In-Reply-To: <203380@nixpkgs.nixlore.dev>
References: <203380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203380#issuecomment-1336197890
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this, @lf-, this is indeed an unwelcome surprise.

Regarding the situation in the codebase: this reminds me of a somewhat related issue regarding support for working with debuginfo on macOS, #178366, that (happily!) has a draft PR that could use some testing and review love: #188347.

However, beyond that connection, I also just did some code spelunking to learn more about the history of `separateDebugInfo`'s platform support, from which I found:

* before `separateDebugInfo` came be ignored on darwin I think by d64f28815486924a6fc3b1d9a46e6925b5d3c2ba, there was an `isLinux` assert
* 2a28bc669124190e28f7d62663eee9ce31759bc8 is the commit that introduced the assert
* ISTM that the assert-introducing commit is the immediate successor on the relevant file [working backwards past a big refactoring commit that pulled a bunch of meta-checks out into a separate file) to ec5b66eb4add9d494d8fb16f6899028750d317a2 which is where the `separateDebugInfo` concept seems to have been originally introduced (see [history](https://github.com/NixOS/nixpkgs/commits/2a28bc669124190e28f7d62663eee9ce31759bc8/pkgs/stdenv/generic/default.nix) ). 

As a result, I wonder if maybe we're simply now in better place re being able to reasonably implement support for `separateDebugInfo` on darwin than was the case all these years ago?
