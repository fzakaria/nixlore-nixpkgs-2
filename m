From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/clamav-unofficial-sigs: init at 7.2
Date: Tue, 15 Dec 2020 14:01:58 +0000
Message-ID: <106453.rc543365139@nixpkgs.nixlore.dev>
In-Reply-To: <106453.patch.b26cb68b4781@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev> <106453.patch.b26cb68b4781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453#discussion_r543365139
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/clamav-unofficial-sigs.nix b/nixos/modules/services/security/clamav-unofficial-sigs.nix
> @@ -0,0 +1,71 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.clamav-unofficial-sigs;
> +in {
> +  options.services.clamav-unofficial-sigs = with types; {
> +    enable = mkEnableOption "Unofficial ClamAV signatures";
> +
> +    extraConfig = mkOption {

By [convention](https://github.com/NixOS/rfcs/pull/42) we should call this option `settings`, much like I did [here](https://github.com/NixOS/nixpkgs/pull/106698).
