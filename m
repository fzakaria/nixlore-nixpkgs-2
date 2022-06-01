From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/multiple-output: codify convention co-installable doc outputs
Date: Wed, 01 Jun 2022 23:04:14 +0000
Message-ID: <175650.rc887366933@nixpkgs.nixlore.dev>
In-Reply-To: <175650@nixpkgs.nixlore.dev>
References: <175650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175650#discussion_r887366933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/multiple-output.chapter.md b/doc/stdenv/multiple-output.chapter.md
> @@ -101,6 +101,8 @@ is meant for libraries, typically residing in `lib/` and `libexec/`. They go to
>  
>  is for user documentation, typically residing in `share/doc/`. It goes to `doc` or `out` by default.
>  
> +Packages SHOULD build offline html documentation if possible (e.g from Sphinx or TexInfo sources). Packages MAY also build and install documentation in different formats (text, pdf, eput). Documentation outputs of different versions of same application SHOULD be co-installable; installing documentation into `share/doc/$name` (not `share/doc/$pname`) is easy way to achieve it.

```suggestion
Packages SHOULD build offline documentation if possible (e.g from Sphinx or TexInfo sources). Packages MAY also build and install documentation in different formats (text, pdf, epub). Documentation outputs of different versions of same application SHOULD be co-installable; installing documentation into `share/doc/$name` (not `share/doc/$pname`) is an easy way to achieve it.
```

A man or info page is also offline documentation. I don't think we need the same information in text, pdf and epub, one is enough. Installing all just duplicates data and increases dependency on tools that generate those formats. For examples all packages that sphinx depends on cannot build their documentation with sphinx. I would also think that plain text formats are always preferable over binary ones. Also I don't think we should download extra sources for the documentation. If they are not contained in the main tarball, we should skip them.



I don't think that is the right place in the documentation because it explains the outputs and where which paths go, and not how they should be build. I would suggest to put it near the end of https://github.com/nixos/nixpkgs/blob/master/doc/contributing/coding-conventions.chapter.md .
