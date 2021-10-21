From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lispPackages CI?
Date: Thu, 21 Oct 2021 11:22:48 +0000
Message-ID: <142457.c948513731@nixpkgs.nixlore.dev>
In-Reply-To: <142457@nixpkgs.nixlore.dev>
References: <142457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142457#issuecomment-948513731
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Should we have a well-defined Continuous Integration setup for the Lisp libraries (`lispPackages`) in nixpkgs? If so then how might that work? Or do we already have one?
>
>I ask for a couple of reasons:
>
>- I've been contributing updates to the Lisp package collection lately and I'm only testing them on Linux-SBCL-x86. I'm wondering if there is an easy way to detect further effects after merge e.g. breakages/unbreakages with other platforms and compilers.
>- The peculiar way that nixpkgs builds Lisp libraries seems to be effective for uncovering bugs in upstream projects. If we can easily browse a matrix of project-compiler-platform build failures this could be a valuable source of bug reports for those projects.

I would say it uncovers more questionable packaging choices than outright bugs, as some people somehow think that having a circular dependence between .asd files is fine as long as single systems can be loaded…

I think architecture and implementation compatibility was checked reasonably well by cl-test-grid

>Maybe a Hydra jobset that builds `map lispPackagesFor [ sbcl ccl abcl clisp gcl ecl ]` on multiple platforms would fit the bill? (Or maybe that's not how things are done these days?)
>
>cc @7c6f434c 

We could quietly make those findable by the Nixpkgs packageset walker as well, I guess…

Presumably, for clisp with need to use some relatively-fresh unreleased snapshot, and gcl… nobody expects too many packages to work there.
