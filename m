From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Mon, 15 Feb 2021 17:39:04 +0000
Message-ID: <112322.rc576346186@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc576307216@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc576307216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r576346186
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,68 @@
> [...]
> +      systemd.packages = [ pkgs.step-ca ];
> +
> +      # configuration file indirection is needed to support reloading
> +      environment.etc."smallstep-ca.json".source = configFile;
> +
> +      systemd.services."step-ca" = {
> +        wantedBy = [ "multi-user.target" ];
> +        reloadIfChanged = true;

It depends if the intention is to restart the service every time configuration changes, as opposed to reloading the service.
