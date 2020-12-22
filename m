From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use newer libproc.h
Date: Tue, 22 Dec 2020 03:32:08 +0000
Message-ID: <107189.c749318549@nixpkgs.nixlore.dev>
In-Reply-To: <107189@nixpkgs.nixlore.dev>
References: <107189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107189#issuecomment-749318549
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit confused by those versions, there's only one version of xnu in nixpkgs AFAIK.

Sorry for not making myself clear. The xnu in nixpkgs now is [`xnu-3789.70.16 on macOS 10.12.6 Source`](https://opensource.apple.com/release/macos-10126.html), and we can find more on https://opensource.apple.com/ againest other version of macOS. Further more, we could find newer `libproc.h` in `/Library/Developer/CommandLineTools/SDKs/MacOSX11.1.sdk` on our own macOS.

What I reviewed is mainly the availability and compatibility of several versions of `libproc.h` itself, NOT the impact of the PR to nixpkgs. If we use `libproc.h` in `xnu`, and in the future update it with newer `xnu` and `Libsystem-osx`, I want to make sure it will be all right. (BTW, `Libsystem-osx-10.12.6` is too old and I have to backport 3 patches on headers for building webkitgtk.)

For test against nixpkgs, I merely run `nix-build -A pkgs.darwin.Libsystem` with this PR and check its contents. No further test been done on libs and binaries depending `Libsystem-osx`.
