From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Sat, 01 May 2021 02:30:51 +0000
Message-ID: <120940.rc624372150@nixpkgs.nixlore.dev>
In-Reply-To: <120940.rc623836041@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev> <120940.rc623836041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#discussion_r624372150
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
> @@ -0,0 +1,167 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.services.self-deploy;
> +
> +  workingDirectory = "/var/lib/self-deploy";

Hmm. I doubt it will be necessary, but it might be a good idea to do anyway. Namespacing it with a `nixos-` prefix will all but ensure there's no chance of a collision.
