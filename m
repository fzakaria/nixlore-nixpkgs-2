From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Mon, 24 Oct 2022 08:43:49 +0000
Message-ID: <191768.rc1003047090@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc1003022696@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc1003022696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1003047090
X-GitHub-Login: Ma27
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

@KFearsoff would you midn taking a look? :)
