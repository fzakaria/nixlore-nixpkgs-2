From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: fix build on aarch64-darwin
Date: Tue, 20 Dec 2022 04:24:43 +0000
Message-ID: <206725.rc1052894845@nixpkgs.nixlore.dev>
In-Reply-To: <206725.patch.da56c131984f@nixpkgs.nixlore.dev>
References: <206725@nixpkgs.nixlore.dev> <206725.patch.da56c131984f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206725#discussion_r1052894845
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
> @@ -16,13 +16,11 @@ let
>      self = python27';
>      pkgsBuildHost = pkgsBuildHost // { python27 = python27'; };
>      # strip down that python version as much as possible
> -    openssl = null;

I added this back since I thought "why would this be required?", and was able to build resholve + a script that uses it just fine.

Should I PR, or is there something I'm missing? (I suspect you removed it to test, but never tested with just libffi removed.)
