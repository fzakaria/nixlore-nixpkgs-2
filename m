From: "MarSoft" <MarSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moonraker and optional runtime dependencies
Date: Tue, 13 Jun 2023 16:22:54 +0000
Message-ID: <236834.c1589639986@nixpkgs.nixlore.dev>
In-Reply-To: <236834@nixpkgs.nixlore.dev>
References: <236834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236834#issuecomment-1589639986
X-GitHub-Login: MarSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cab404 yes, this PR looks like the solution.

> First of all, for NixOS distribution it will probably be better to set SYS_MOD_PATH to None, as that should enable direct importing. I might be wrong though.

This won't work with the *currently used* version of Moonraker because of https://github.com/Arksine/moonraker/issues/669 — they pre-fill `SYS_MOD_PATH` with some "well-known" directories (which are absent on NixOS) and then loop over `SYS_MOD_PATH` trying to import from one of the locations. If `SYS_MOD_PATH` is None then *this code version* will just crash with `TypeError: NoneType object is not iterable`.
Current `master` branch of Moonraker already contains a fix for this issue — now they'll use "direct import" without any `sys.path` mangling when `SYS_MOD_PATH` variable is empty, and it is on NixOS. More details can be found in the comments to this PR to Moonraker: https://github.com/Arksine/moonraker/pull/670

But what I'm curious about is how (in general) could I "inject" additional Python dependency to some application which is described in NixOS somewhat like `moonraker` currently is — i.e. when the list of dependencies is an internal `let` variable which I cannot change. I think it should be somehow possible to do using `overrideAttrs` or `override`, but I don't understand the Nix machinery well enough to find out how.

Anyway, for now I will just use my workaround, and once #237404 is merged I'll finally be able to switch to the nice-looking `useGpiod` option.
Just to emphasize, adding `useGpiod` option won't help by itself; we should also make sure that we use `moonraker` version containing this commit: https://github.com/Arksine/moonraker/commit/1a5cf565328395e05f8879808d12861c94a1172b — the one fixing https://github.com/Arksine/moonraker/issues/669.
