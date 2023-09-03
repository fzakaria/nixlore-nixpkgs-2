From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: update package, init module, add vm test
Date: Sun, 03 Sep 2023 23:25:14 +0000
Message-ID: <253022.rc1314332954@nixpkgs.nixlore.dev>
In-Reply-To: <253022.rc1314316769@nixpkgs.nixlore.dev>
References: <253022@nixpkgs.nixlore.dev> <253022.rc1314316769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253022#discussion_r1314332954
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -0,0 +1,104 @@
> [...]
> +        KillMode = "process";
> +        KillSignal = "SIGINT";
> +        Restart = "on-failure";
> +        RestartSec = 5;
> +        StandardOutput = "syslog";
> +        StandardError = "syslog";
> +        SyslogIdentifier = "stalwart-mail";
> +

Should we register some static user and group ID in `misc/ids.nix` then?

It might also make sense with the Maildir storage mode, storing a lot of files
which are not instant to chown by systemd when the service starts.

However the DynamicUser approach does make more sense in the setup using S3
and an external database.
