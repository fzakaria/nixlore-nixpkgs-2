From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation-script: add option to diff system on user activation
Date: Tue, 03 Jan 2023 18:25:10 +0000
Message-ID: <208902.rc1060845646@nixpkgs.nixlore.dev>
In-Reply-To: <208902.patch.846dbcc597c4@nixpkgs.nixlore.dev>
References: <208902@nixpkgs.nixlore.dev> <208902.patch.846dbcc597c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208902#discussion_r1060845646
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -200,6 +206,11 @@ in
>    config = {
>      system.activationScripts.stdio = ""; # obsolete
>  
> +    system.activationScripts.diff = lib.mkIf config.system.showSystemDiffOnRebuild ''
> +      if [[ -e /run/current-system ]]; then
> +        ${config.nix.package}/bin/nix store diff-closures /run/current-system "$systemConfig"

Wouldn't this fail if the `nix-command` experimental feature is not enabled? Could be addressed by adding an assertion that the feature needs to be enabled, but it's also a bit questionable whether we want such core functionality to depend on experimental Nix features.
