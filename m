From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Sun, 10 Jan 2021 20:39:23 +0000
Message-ID: <100861.c757540352@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-757540352
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have a minor comment that doesn't warrant its own issue: the derivation doesn't include a .desktop file to start Mathematica. I would be surprised if it's not in the binary blob somewhere, and most likely the derivation just needs minor tweaking to include it.
> 
> I don't use this type of file and know nothing about them, but for anyone interested in doing this keep in mind that we launch a wrapper script to set environment variables, and simply exposing an existing file will likely show the same issues we had here.

I don't think this would be an issue, because the wrapper script replaces the `Mathematica` binary anyway (moving the original one to `.Mathematica-wrapped`). It's really a case of probably adding one line to the derivation which copies the .desktop file from the sources to `$out/share/applications`. I would do it myself, but I don't have a Mathematica license so can't build it (this issue was reported to me by a friend).
