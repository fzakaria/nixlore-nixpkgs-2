From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-branchless: add support for Darwin builds
Date: Tue, 31 Aug 2021 12:41:20 +0000
Message-ID: <136287.rc699283205@nixpkgs.nixlore.dev>
In-Reply-To: <136287.patch.6426b77acd01@nixpkgs.nixlore.dev>
References: <136287@nixpkgs.nixlore.dev> <136287.patch.6426b77acd01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136287#discussion_r699283205
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix b/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix
> @@ -2,11 +2,16 @@
> [...]
>  , rustPlatform
>  , sqlite
> +, stdenv
> +, Security
> +, SystemConfiguration
>  }:
>  
> +with lib;

A top-level `with` like this can make scoping confusing.  It can be worth it sometimes, but in this case you're only using it once, so please just do `lib.optionals` and drop the `with`.
