From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright
Date: Thu, 09 Feb 2023 10:29:18 +0000
Message-ID: <215450.c1423961613@nixpkgs.nixlore.dev>
In-Reply-To: <215450@nixpkgs.nixlore.dev>
References: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450#issuecomment-1423961613
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, a few points here:

1. Are you running Ubuntu (or another distribution) with Nix install oder NixOS? Either way, running Playwright from Nixpkgs should work, as long as you're using the browser bundle from there as well, and not installing it through Playwright (and **not** using `playwright install` or `playwright install-deps`) .

2. The [`playwright`](https://pypi.org/project/playwright/) Python package includes a CLI. It's what you get when running `python -m playwright`. Python's packaging system (and by extension, Nixpkgs) exposes this as a `playwright` binary for convenience:

Example
```shell
$ nix build --impure --expr 'with builtins; with getFlake "nixpkgs"; legacyPackages.x86_64-linux.python3.withPackages (p: [p.playwright])'
$ ./result/bin/python -m playwright
Usage: playwright [options] [command]

Options:
  -V, --version                          output the version number
  -h, --help                             display help for command

Commands:
  open [options] [url]                   open page in browser specified via -b, --browser
  codegen [options] [url]                open page and generate code for user actions
  install [options] [browser...]         ensure browsers necessary for this version of Playwright are installed
  install-deps [options] [browser...]    install dependencies necessary to run browsers (will ask for sudo permissions)
  cr [options] [url]                     open page in Chromium
  ff [options] [url]                     open page in Firefox
  wk [options] [url]                     open page in WebKit
  screenshot [options] <url> <filename>  capture a page screenshot
  pdf [options] <url> <filename>         save page as pdf
  show-trace [options] [trace...]        show trace viewer
  help [command]                         display help for command
```
3. `playwright install-deps chrome` won't work. This is expected, because Playwright doesn't know how to install dependencies on NixOS. You'll instead need use the browser bundle (which come with all dependencies in the closure) packaged in Nixpkgs.

All in all, if you want a CLI, try this one-liner:
```shell
PLAYWRIGHT_BROWSERS_PATH=$(nix build --print-out-paths --no-link nixpkgs#playwright.browsers) nix run nixpkgs#playwright -- open nixos.org 
```
> the official nix package `playwright` is not really made to be the `playwright` cli tool

As mentioned above, the Nixpkgs package currently points to `python3Packages.playwright`, which includes the CLI. Although when developing using Playwright, you won't actually be needing the CLI. Set the `PLAYWRIGHT_BROWSERS_PATH` environment variable to the output of `nixpkgs#playwright.browsers` instead.

> I know the browser dependencies are installed

You probably have system-wide Firefox and / or Chrome installations, which are completely independent of Playwright. In fact, this is also the case when using Playwright on non-Nix(OS), since `playwright install` would normally install custom browser builds which are only used by Playwright and nothing else.
