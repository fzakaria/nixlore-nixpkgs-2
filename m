From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ackee: init at 3.1.1
Date: Wed, 23 Jun 2021 00:37:06 +0000
Message-ID: <122822.rc656672405@nixpkgs.nixlore.dev>
In-Reply-To: <122822.patch.c86a9a31d34d@nixpkgs.nixlore.dev>
References: <122822@nixpkgs.nixlore.dev> <122822.patch.c86a9a31d34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122822#discussion_r656672405
X-GitHub-Login: aanderse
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

Out of curiosity what does this represent?
```
services.ackee.settings.foo = null;
```
