From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sat, 15 Oct 2022 15:26:12 +0000
Message-ID: <191768.rc996319982@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc996053565@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc996053565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r996319982
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -377,390 +268,945 @@ in {
> [...]
>        ) "Datasource passwords will be stored as plaintext in the Nix store!")
>        (optional (
>          any (x: x.secure_settings != null) cfg.provision.notifiers
>        ) "Notifier secure settings will be stored as plaintext in the Nix store!")
> +      (optional (
> +        builtins.isList cfg.provision.datasources
> +      ) ''
> +          Provisioning Grafana datasources with options had been deprecated.

That's right, I kinda derped. Another option would be `was deprecated` I guess, but it looks like Nixpkgs has an unofficial convention to use `has been deprecated`.
