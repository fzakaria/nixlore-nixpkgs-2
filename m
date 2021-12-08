From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osticket: add module
Date: Wed, 08 Dec 2021 12:49:39 +0000
Message-ID: <148959.rc764836000@nixpkgs.nixlore.dev>
In-Reply-To: <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev> <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959#discussion_r764836000
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/osticket/default.nix b/nixos/modules/services/misc/osticket/default.nix
> @@ -0,0 +1,282 @@
> [...]
> +      } ${user} ${group} - ${pkg}/include/ost-sampleconfig.php"
> +      ];
> +
> +      # It would be nice to replace this with fetchmail which has IMAP IDLE
> +      # That way, tickets would be seen immediately
> +      systemd.services."${user}-cron" = mkIf cfg.enablePolling {
> +        description = "osTicket email polling";
> +        script = "${pkg}/bin/osticket_cron";

```suggestion
        serviceConfig.ExecStart = "${myPhp}/bin/php ${pkg}/api/cron.php";
```
