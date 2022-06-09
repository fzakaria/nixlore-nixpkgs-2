From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/source-types.nix: remove redundant sourceType
Date: Thu, 09 Jun 2022 21:39:29 +0000
Message-ID: <175498.c1151650405@nixpkgs.nixlore.dev>
In-Reply-To: <175498@nixpkgs.nixlore.dev>
References: <175498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175498#issuecomment-1151650405
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're sure those binary elements aren't used in building the package's derivation outputs, then they are not relevant to the package's [`sourceProvenance`](https://github.com/NixOS/nixpkgs/blob/a785565fb9f75c7361232b3da1c4384e8f0da8a2/doc/stdenv/meta.chapter.md?plain=1#L255):
> 

Sure, that's what I do - but here I was referring to why it's not sufficient to just mark the downloaded source file(s) derivation with a `sourceProvenance` as a potential solution to not being able to sensibly tag a part-compiled-part-binary package without having `fromSource`. Sometimes the `src` file is literally a tarball with the source code ... and a directory full of dependencies as jars. These packages deserve to differentiable from those that are pure jar downloads.
