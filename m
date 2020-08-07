From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Fri, 07 Aug 2020 07:27:03 +0000
Message-ID: <94804.rc466869284@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466731770@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466731770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466869284
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/gc.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/gc.nix
> @@ -0,0 +1,24 @@
> [...]
> +let
> +
> +  inherit (lib) types mkIf mkOption;
> +  cfg = config.services.hercules-ci-agent;
> +
> +in
> +{
> +  options.services.hercules-ci-agent = {

If it's required for correct operation, why not assert some of the `nix.gc` options being set, and exposing the `--max-freed` option in the `nix.gc` namespace (and module) as an option?

You shouldn't cross boundaries of this module, and it's something useful for all NixOS users, not just people configuring the `hercules-ci-agent`.
