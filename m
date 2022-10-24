From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Mon, 24 Oct 2022 08:21:35 +0000
Message-ID: <191768.rc1003022696@nixpkgs.nixlore.dev>
In-Reply-To: <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1003022696
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -377,396 +294,958 @@ in {
> [...]
>        (optional (
>          any (x: x.secure_settings != null) cfg.provision.notifiers
> -      ) "Notifier secure settings will be stored as plaintext in the Nix store!")
> +      ) "Notifier secure settings will be stored as plaintext in the Nix store! Use file provider instead.")
> +      (optional (
> +        builtins.isList cfg.provision.datasources
> +      ) ''
> +          Provisioning Grafana datasources with options has been deprecated.

This warning seems to be triggering for me in a config that isn't using datasources provisioning. Could it be because the option defaults to `[]`? Haven't really debugged it yet.
