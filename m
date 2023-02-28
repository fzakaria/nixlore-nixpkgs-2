From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkt: init at version 0.6.1
Date: Tue, 28 Feb 2023 15:00:28 +0000
Message-ID: <218803.rc1120208005@nixpkgs.nixlore.dev>
In-Reply-To: <218803.rc1120166746@nixpkgs.nixlore.dev>
References: <218803@nixpkgs.nixlore.dev> <218803.rc1120166746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218803#discussion_r1120208005
X-GitHub-Login: D4ndellion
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

Can't you just use `overrideAttrs` like on all other packages? I'm also not entirely sure how features interact with `cargoHash`, surely if features pull in more dependencies this hash would also need updating anyways?
