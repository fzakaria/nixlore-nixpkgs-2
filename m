From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "wayland: mark as broken on darwin""
Date: Mon, 06 Feb 2023 09:27:13 +0000
Message-ID: <214895.c1418771529@nixpkgs.nixlore.dev>
In-Reply-To: <214895@nixpkgs.nixlore.dev>
References: <214895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214895#issuecomment-1418771529
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed `wayland.meta.platforms` does include Darwin, but this is correct, as the package does build for Darwin and contain useful functionality. It does not include _all_ functionality, but that's not something that `meta.platforms` can encode.

I'm having an unofficial full-fledged Wayland package on macOS [in my repo](https://github.com/wegank/nur-packages/blob/main/pkgs/development/libraries/wayland/default.nix), so doing a simple comparison, I don't agree if what betweens _useful_ and _all_ functionality includes the non-existence of headers in `wayland.dev` and libraries in `wayland`:

```bash
$ find result-dev/
result-dev/
result-dev//nix-support
result-dev//nix-support/propagated-build-inputs
result-dev//lib
result-dev//lib/pkgconfig
result-dev//lib/pkgconfig/wayland-scanner.pc
result-dev//share
result-dev//share/aclocal
result-dev//share/aclocal/wayland-scanner.m4
```

> (I'm also happy to go through and fix any incorrect occurrences on `wayland.meta.platforms` or similar — there seem to be a few but not that many. But I'd leave it for a few days, because I'm about to PR full FreeBSD support for our Wayland package, including the libraries, and that'll make it easier to test what the actually supported platforms for each compositor are: just Linux, or Linux+FreeBSD.)

I'll be happy to test `epoll-shim` on macOS, if you decide to use the latest git version.
