From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Fri, 03 Jan 2025 08:11:29 +0000
Message-ID: <242084.rc1901552691@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1900929727@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1900929727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1901552691
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -439,5 +489,37 @@ in
> [...]
> +      wantedBy = [ "timers.target" ];
> +      timerConfig = {
> +        OnCalendar = cfg.exporter.onCalendar;
> +        AccuracySec = "5m";
> +      };
> +    };
> +
> +    systemd.services.paperless-exporter = {

Sounds good. However, this is now constantly causing those messages when the triggers happen:

```
simple # [  129.600073] systemd[1]: paperless-consumer.service: multiple trigger source candidates for exit status propagation (paperless-exporter.service, paperless-exporter.service), skipping.
```

Ideas?
