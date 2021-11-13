From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: add note for Flake usage
Date: Sat, 13 Nov 2021 15:53:28 +0000
Message-ID: <145714.c968089740@nixpkgs.nixlore.dev>
In-Reply-To: <145714@nixpkgs.nixlore.dev>
References: <145714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145714#issuecomment-968089740
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a better way to detect if we are under flakes?

This is how `impure.nix` does it. So I think what I'm doing is fine. I am simply checking to see if `builtins` has `currentSystem` or not. If not, then we must be in pure eval mode. Though it would be awesome if there was a library function that handled this check instead, maybe we could write one.

```
error: attribute 'currentSystem' missing

       at /nix/store/2ighdnh07y10my6466cm6rxv629dgyr9-nixpkgs-src/pkgs/top-level/impure.nix:18:43:

           17|   # (build, in GNU Autotools parlance) platform.
           18|   localSystem ? { system = args.system or builtins.currentSystem; }
             |                                           ^
           19|
(use '--show-trace' to show detailed location information)
```
