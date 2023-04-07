From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: Add gappsWrapperArgs to wrapProgram
Date: Fri, 07 Apr 2023 11:21:08 +0000
Message-ID: <221441.c1500199512@nixpkgs.nixlore.dev>
In-Reply-To: <221441@nixpkgs.nixlore.dev>
References: <221441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221441#issuecomment-1500199512
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The documentation [mentions](https://github.com/NixOS/nixpkgs/blob/955cf9d5dde0105399505b7dea462edf1706713d/doc/languages-frameworks/gnome.section.md#when-using-wrapgappshook-with-special-derivers-you-can-end-up-with-double-wrapped-binaries-ssec-gnome-common-issues-double-wrapped) that with special derivers we end up with double wrapping but insomnia is packaged with `stdenv.mkDerivation`. Is this still going to be an issue?

`stdenv.mkDerivation` doesn't indeed cause the double wrapping; it's the `wrapGAppsHook` in `nativeBuildInputs` and `wrapProgram` in `preFixup` that makes the binary doubly wrapped. 

```bash
$ ls -a result/bin
.   insomnia           .insomnia-wrapped_
..  .insomnia-wrapped  ..insomnia-wrapped-wrapped
```
