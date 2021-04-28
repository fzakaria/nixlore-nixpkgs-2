From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Wed, 28 Apr 2021 18:39:36 +0000
Message-ID: <106465.rc622443668@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.12368c04d121@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.12368c04d121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r622443668
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpnc-scripts/default.nix b/pkgs/tools/networking/vpnc-scripts/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, fetchgit
> +, makeWrapper
> +, nettools, gawk, openresolv, coreutils, gnugrep

Great work so far👍. Unfortunately the new dependency of [`openresolv`](https://github.com/NixOS/nixpkgs/blob/e7e72e070b9a82730e97134bf33d6a7e608a6bf3/pkgs/tools/networking/openresolv/default.nix#L38) breaks the build on macOS which is unfortunate as it was working before.

Can/does `openresolv` also work on macOS?
