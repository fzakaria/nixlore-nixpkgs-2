From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armTrustedFirmwareRK3399 (misc/arm-trusted-firmware/default.nix): incorrect license, should be unfreeRedistributable
Date: Mon, 07 Feb 2022 20:16:57 +0000
Message-ID: <148890.c1031879737@nixpkgs.nixlore.dev>
In-Reply-To: <148890@nixpkgs.nixlore.dev>
References: <148890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148890#issuecomment-1031879737
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think the BSD license actually does require the distribution of source code, so it _could_ be correct that the binary blob is being licensed in the upstream repo under BSD-3.

For free software licenses, the nixpkgs `license` field refers to the licensing terms of the _source code_ of the relevant package.  This should be obvious.

If this were not the case, then `licenses.nix` would need to set `unfree=true` for the BSD license, since binaries without source code do not meet the [definition of free software](https://www.gnu.org/philosophy/free-sw.html.en#make-changes), which states that "accessibility of source code is a necessary condition for free software."

It is not self-consistent to argue that both (a) `lib.licenses.bsd3` includes binaries which lack source code and (b) `lib.licenses.bsd3.unfree` should be `false`.  You can have one or the other, but not both.
