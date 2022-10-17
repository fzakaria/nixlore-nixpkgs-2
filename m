From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsx86Darwin: init
Date: Mon, 17 Oct 2022 13:04:28 +0000
Message-ID: <161657.c1280828901@nixpkgs.nixlore.dev>
In-Reply-To: <161657@nixpkgs.nixlore.dev>
References: <161657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161657#issuecomment-1280828901
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think in general it's very simple to override the system of the package set, so there's no need for a specific set, unless there's more complex changes to be done to make it work, or a particular reason for it to exist.

Well for one, the premise isn't true: It's not at all simple to override the system of a package set AFAIK. You need to re-import nixpkgs which non-trivial in everything but the simplest cases. Non-trivial example:

```Nix
{ pkgs, ... }:
{
  nixpkgs.overlays = [ (final: prev: { baz = ...; }) ];
  foo = with pkgs; [ bar pkgsx86Darwin.baz ];
}
```

> rosetta

This package set is that it's technically also usable under x86_64-darwin. This actually has a use-case in cross-arch configs.

In the example above, we'd get aarch64 bar and x86 baz on aarch64 while we'd get x86 versions of both on x86; it's compatible.
