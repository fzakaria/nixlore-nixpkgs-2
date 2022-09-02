From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Fri, 02 Sep 2022 12:59:19 +0000
Message-ID: <119132.rc961653995@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc961089862@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc961089862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r961653995
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,438 @@
> [...]
> +
> +let
> +  cfg = config.services.mobilizon;
> +
> +  user = "mobilizon";
> +  group = "mobilizon";
> +
> +  package = pkgs.mobilizon;

The convention in Nixpkgs I encountered so far is, that `package` should only be an option if there is actually a second implementation in Nixpkgs. Otherwise overriding via an overlay makes more sense imo.
