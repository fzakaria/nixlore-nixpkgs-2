From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gobgpd: init at 2.26.0
Date: Mon, 05 Apr 2021 12:02:33 +0000
Message-ID: <111316.rc607053758@nixpkgs.nixlore.dev>
In-Reply-To: <111316.patch.45cffe798503@nixpkgs.nixlore.dev>
References: <111316@nixpkgs.nixlore.dev> <111316.patch.45cffe798503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111316#discussion_r607053758
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gobgpd.nix b/nixos/modules/services/networking/gobgpd.nix
> @@ -0,0 +1,73 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.gobgpd;
> +  format = pkgs.formats.toml { };
> +in {
> +  options.services.gobgpd = {
> +    enable = mkEnableOption "Whether to enable GoBGP Routing Daemon.";

You'll find that some of the text here is redundant. Please take a look at the [definition](https://github.com/NixOS/nixpkgs/blob/e2080b39e60b5d5113d6c226e49d946ce32b1a25/lib/options.nix#L97) of `mkEnableOption`.
