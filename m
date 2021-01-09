From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 09 Jan 2021 14:15:06 +0000
Message-ID: <108562.rc554431910@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r554431910
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -1,4 +1,6 @@
> -{ stdenv
> +{ pkgs

In general, using `pkgs` like that inside expressions increases eval time. See: https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-379678500

But if you wish to design `octave-packages.nix` in a way that will not put into scope all packages from `top-level.nix` (differently than what I did in https://github.com/NixOS/nixpkgs/pull/106599 ), than that's justified.
