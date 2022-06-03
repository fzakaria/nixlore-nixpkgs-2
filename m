From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/multiple-output: codify convention co-installable doc outputs
Date: Fri, 03 Jun 2022 01:59:27 +0000
Message-ID: <175650.rc888551958@nixpkgs.nixlore.dev>
In-Reply-To: <175650.rc887366933@nixpkgs.nixlore.dev>
References: <175650@nixpkgs.nixlore.dev> <175650.rc887366933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175650#discussion_r888551958
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/multiple-output.chapter.md b/doc/stdenv/multiple-output.chapter.md
> @@ -101,6 +101,8 @@ is meant for libraries, typically residing in `lib/` and `libexec/`. They go to
>  
>  is for user documentation, typically residing in `share/doc/`. It goes to `doc` or `out` by default.
>  
> +Packages SHOULD build offline html documentation if possible (e.g from Sphinx or TexInfo sources). Packages MAY also build and install documentation in different formats (text, pdf, eput). Documentation outputs of different versions of same application SHOULD be co-installable; installing documentation into `share/doc/$name` (not `share/doc/$pname`) is easy way to achieve it.

I strongly disagree about not downloading extra sources. We are building distribution, and it means making things reasonable uniform, predictable and working out-of-the-box, and that means patching up different odd things upstream does, like maintaining documentation separately, having DIY configure scripts or calling `git describe` at build time.

But since separate documentation sometimes comes at [price](https://github.com/NixOS/nixpkgs/pull/168341#issuecomment-1143834757), and is extra hassle for nixpkgs maintainer, I will add another sentence that says that out-of-tarball documentation is not SHOULD but MAY.

Also, I would keep "html" part. Otherwise we can end up with different packages fulfilling SHOULD part with different formats.

As far as moving to different part of manual -- good idea, coding conventions definitely fits  better. I'll do it.
