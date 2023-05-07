From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: impure glibc error when building formats
Date: Sun, 07 May 2023 22:25:25 +0000
Message-ID: <230519.c1537553830@nixpkgs.nixlore.dev>
In-Reply-To: <230519@nixpkgs.nixlore.dev>
References: <230519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230519#issuecomment-1537553830
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick note: I am fairly convinced now that `/bin/sh` is causing problem because preloading libfaketime causes a glibc conflict.

We should probably patch `$sh`, or `$targetsh`, in the perl Configure script so that perl calls a nix shell. @veprbl if you know the appropriate person to cc for perl stuff, please do, I don't think I can patch perl correctly on my own.
