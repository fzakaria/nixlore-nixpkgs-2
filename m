From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper mktemp invokation incompatible with MacOS
Date: Tue, 03 Oct 2023 08:28:29 +0000
Message-ID: <258607.c1744465262@nixpkgs.nixlore.dev>
In-Reply-To: <258607@nixpkgs.nixlore.dev>
References: <258607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258607#issuecomment-1744465262
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah cool! So it basically already works that way. Setting `nativeTools = false` actually enables the import.

Your explanation led me to find https://github.com/NixOS/nixpkgs/pull/11798 where this logic was first introduced. The discussion there is very interesting, afaiu we need to restore `PATH` to its original value so things like linker scripts will still find the intended executables.

I think that the commit that introduced the `mktemp` should have added it before the path gets restored.
