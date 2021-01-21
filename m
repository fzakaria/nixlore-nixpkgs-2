From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convco: init at 0.3.2
Date: Thu, 21 Jan 2021 23:21:45 +0000
Message-ID: <110375.rc562262155@nixpkgs.nixlore.dev>
In-Reply-To: <110375.patch.65ea0f1482dc@nixpkgs.nixlore.dev>
References: <110375@nixpkgs.nixlore.dev> <110375.patch.65ea0f1482dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110375#discussion_r562262155
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/convco/default.nix b/pkgs/development/tools/convco/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, fetchFromGitHub, openssl, perl, pkg-config, rustPlatform

Since `stdenv` is unused, we can get rid of it!

Additionally, we should move `rustPlatform` higher in the order as a result of the recently-merged https://github.com/NixOS/nixpkgs/pull/110060 (which boils down to: "arguments should be listed in the order they are used, with the exception of `lib` which should always go first").

```suggestion
{ lib, rustPlatform, fetchFromGitHub, openssl, perl, pkg-config
```
