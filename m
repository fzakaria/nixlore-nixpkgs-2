From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Sun, 27 Nov 2022 13:06:21 +0000
Message-ID: <193757.rc1032928572@nixpkgs.nixlore.dev>
In-Reply-To: <193757.rc990658500@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev> <193757.rc990658500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#discussion_r1032928572
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -346,26 +344,60 @@ in
> [...]
> +          freeformType = settingsFormat.type;
> +          options = {
> +            LogLevel = mkOption {
> +              type = types.enum [ "QUIET" "FATAL" "ERROR" "INFO" "VERBOSE" "DEBUG" "DEBUG1" "DEBUG2" "DEBUG3" ];
> +              default = "INFO"; # upstream default
> +              description = lib.mdDoc ''
> +                Gives the verbosity level that is used when logging messages from sshd(8). The possible values are:
> +                QUIET, FATAL, ERROR, INFO, VERBOSE, DEBUG, DEBUG1, DEBUG2, and DEBUG3. The default is INFO. DEBUG and DEBUG1

fixed
