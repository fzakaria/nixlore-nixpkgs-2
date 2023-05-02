From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only disable aligned_alloc for darwin build/host/target platforms
Date: Tue, 02 May 2023 19:41:55 +0000
Message-ID: <226290.c1532048069@nixpkgs.nixlore.dev>
In-Reply-To: <226290@nixpkgs.nixlore.dev>
References: <226290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226290#issuecomment-1532048069
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > cross-building a darwin gcc from linux
> 
> > macOS/Darwin is a special case, as not the whole OS is open-source. It’s only possible to cross compile between aarch64-darwin and x86_64-darwin. aarch64-darwin support was recently added, so cross compilation is barely tested.
> 
> https://nix.dev/tutorials/cross-compilation#determining-the-host-platform-config
> 
> So I would say it is fine

It may not work today, but won't we like to be able to cross-compile to darwin in the future?

If I seem overly concerned about adding these special cases, it's because I've spent quite some time finding and fixing reproducibility ruining special cases already[0]. I'd rather not leave more for future contributors to untangle.

[0] Apart from this PR, there are https://github.com/NixOS/nixpkgs/pull/226048, https://github.com/NixOS/nixpkgs/pull/223861, https://github.com/NixOS/nixpkgs/pull/225328, of which two trigger mass rebuilding.

EDIT: almost forgot https://github.com/NixOS/nixpkgs/pull/229377.
