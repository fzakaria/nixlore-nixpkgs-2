From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Thu, 18 Feb 2021 01:44:53 +0000
Message-ID: <112322.rc578067706@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc577887682@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc577887682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r578067706
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,133 @@
> [...]
> +        wantedBy = [ "multi-user.target" ];
> +        restartTriggers = [ configFile ];
> +        reloadIfChanged = true; # allow reloads for more service availability
> +        unitConfig = {
> +          ConditionFileNotEmpty = ""; # override upstream
> +        };
> +        serviceConfig = {
> +          Environment = "HOME=$STATE_DIRECTORY";

It should be fine, I believe it's standard behavior.
