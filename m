From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkt: init at version 0.6.1
Date: Tue, 28 Feb 2023 15:09:13 +0000
Message-ID: <218803.rc1120222711@nixpkgs.nixlore.dev>
In-Reply-To: <218803.rc1120166746@nixpkgs.nixlore.dev>
References: <218803@nixpkgs.nixlore.dev> <218803.rc1120166746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218803#discussion_r1120222711
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bkt/default.nix b/pkgs/tools/misc/bkt/default.nix
> @@ -0,0 +1,30 @@
> +{ rustPlatform
> +, fetchFromGitHub
> +, lib
> +, doCheck ? true
> +, withFeatures ? p: p

> surely if features pull in more dependencies this hash would also need updating anyways

yes, I think this is the case

> Can't you just use overrideAttrs like on all other packages

I'm not sure; the issue is that `overrideAttrs` overrides the set that is passed to `mkDerivation` and not to `buildRustPackage`, I had some issues with this in the past.
