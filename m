From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: writeScript does not patch shebang lines
Date: Wed, 28 Aug 2024 15:34:21 +0000
Message-ID: <215671.c2315688972@nixpkgs.nixlore.dev>
In-Reply-To: <215671@nixpkgs.nixlore.dev>
References: <215671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215671#issuecomment-2315688972
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is won't be pretty, because the right interpreter must be brought into scope.
That means parsing the shebang line with Nix string operations, e.g. a regex, and then guessing which package to get.
It also means that we have to discourage things like `readFile myScriptDrv` because that's unnecessary IFD.

Considering all that, it seems better to have a function that just has a `shebang` parameter, with perhaps a runtime check to make sure we're not prepending to an existing shebang.
However, I don't see how that would integrate nicely into the existing `write*` functions.
`mkDerivation` is even worse, because it has no way to figure out that it's going to write some script, and assuming `bash` or `sh`, it may not even have a bash that runs on the `hostPlatform`, so even that would not work in cross or static scenarios either.
