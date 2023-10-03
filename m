From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper mktemp invokation incompatible with MacOS
Date: Tue, 03 Oct 2023 09:03:25 +0000
Message-ID: <258607.c1744541782@nixpkgs.nixlore.dev>
In-Reply-To: <258607@nixpkgs.nixlore.dev>
References: <258607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258607#issuecomment-1744541782
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah cool! So it basically already works that way. Setting `nativeTools = false` actually enables the import.

Oh, I see, thanks! I overlooked one negation.

> I think that the commit that introduced the `mktemp` should have added it before the path gets restored.

That seems like it could solve the issue, too. Perhaps it's easier to just resolve `mktemp` before the `PATH` is reset and then still invoke it later, since [there is some more code in-between](https://github.com/NixOS/nixpkgs/blob/59998678277cf465e749a144cf707021285bdf82/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L239-L249).

I had opened https://github.com/NixOS/nixpkgs/pull/258608 that replaces the `mktemp` invocation by a portable one. That approach was easier to test in my use-case without rebuilding the world.
