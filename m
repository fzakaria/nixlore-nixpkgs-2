From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Thu, 19 Jan 2023 16:09:06 +0000
Message-ID: <210666.rc1081494484@nixpkgs.nixlore.dev>
In-Reply-To: <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1081494484
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,291 @@
> [...]
> +}:
> +with lib; let
> +  cfg = config.services.autosuspend;
> +
> +  general =
> +    filterAttrs
> +    (_: v: v != null)
> +    (removeAttrs cfg ["enable" "package" "checks" "wakeups"]);

this is a good sign that the service could use an RFC42 [settings option](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) instead. most of the options look like they will not be very useful to the average user, with such a settings option they wouldn't have to be defined in the module.
