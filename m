From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Mon, 17 Aug 2020 04:01:00 +0000
Message-ID: <94804.rc471220188@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466600234@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466600234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r471220188
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/deploy-keys.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/deploy-keys.nix
> @@ -0,0 +1,73 @@
> +{ config, lib, options, pkgs, ... }:

>  fails nixos-rebuild, when setting it on the machine:
> ```
> error: The option `deployment' defined in `/etc/nixos/configuration.nix' does not exist.
> (use '--show-trace' to show detailed location information)
> ```

fyi that was taken care of.

> Also, relying on things provided by nixops, or reading stuff from inside nixops has proven to be super painful.

At least I could fix it in a single place for everyone. It's even possible to adapt `config` to the `options` provided as was shown. Nonetheless I've decided not to continue the pioneering, because even if successful the cost/benefit seems a bit off.
