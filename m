From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: init package and module at 0.22.1
Date: Sun, 22 Oct 2023 22:39:59 +0000
Message-ID: <258030.rc1367981132@nixpkgs.nixlore.dev>
In-Reply-To: <258030.patch.fceab39de220@nixpkgs.nixlore.dev>
References: <258030@nixpkgs.nixlore.dev> <258030.patch.fceab39de220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258030#discussion_r1367981132
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,95 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.stash;
> +in
> +{
> +  options = {
> +    services.stash = {

It seems like there is a configuration file, but that they recommend most of the configuration to be done through the web interface. Maybe we should create a freeform `settings` option for this config file? `ip` (`host`) and `port` would have to be moved inside `settings`.

https://docs.stashapp.cc/advanced-tutorials/advanced-configuration-options/
