From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Sun, 09 Oct 2022 13:37:12 +0000
Message-ID: <191922.rc990790038@nixpkgs.nixlore.dev>
In-Reply-To: <191922.patch.8d5a404437ab@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.patch.8d5a404437ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r990790038
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/karma.nix b/nixos/modules/services/monitoring/karma.nix
> @@ -0,0 +1,124 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.karma;
> +  yaml = pkgs.formats.yaml { };
> +in
> +{
> +  options.services.karma = {
> +    enable = mkEnableOption (mdDoc "the Karma dashboard service.");

`mkEnableOption` already includes a trailing period so this would result in 2 periods being rendered.
