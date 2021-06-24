From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ackee: init at 3.1.1
Date: Thu, 24 Jun 2021 22:00:53 +0000
Message-ID: <122822.rc658312009@nixpkgs.nixlore.dev>
In-Reply-To: <122822.rc656672405@nixpkgs.nixlore.dev>
References: <122822@nixpkgs.nixlore.dev> <122822.rc656672405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122822#discussion_r658312009
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ackee.nix b/nixos/modules/services/web-apps/ackee.nix
> @@ -0,0 +1,131 @@
> [...]
> +  };
> +in
> +{
> +  options.services.ackee = {
> +    enable = mkEnableOption "the Ackee analytics tool";
> +
> +    settings = mkOption {
> +      type = with types; attrsOf (nullOr (oneOf [ str path package ]));

I guess it could be used to unset one of the default environment variables, but that doesn’t make much sense, so I removed the `nullOr`.
