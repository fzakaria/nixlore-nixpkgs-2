From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus.alertmanagerIrcRelay: init
Date: Sat, 21 May 2022 22:19:09 +0000
Message-ID: <171276.rc878766683@nixpkgs.nixlore.dev>
In-Reply-To: <171276.patch.0810a6e018ee@nixpkgs.nixlore.dev>
References: <171276@nixpkgs.nixlore.dev> <171276.patch.0810a6e018ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171276#discussion_r878766683
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix b/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix
> @@ -0,0 +1,97 @@
> [...]
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.alertmanager-irc-relay;
> +      defaultText = literalExpression "pkgs.alertmanager-irc-relay";
> +      description = "Alertmanager IRC Relay package to use.";
> +    };
> +
> +    configuration = mkOption {

```suggestion
    settings = mkOption {
```

Should follow RFC42 and likely use pkgs.formats.yaml.
