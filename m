From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: update package, init module, add vm test
Date: Sun, 03 Sep 2023 21:07:46 +0000
Message-ID: <253022.rc1314316769@nixpkgs.nixlore.dev>
In-Reply-To: <253022.patch.8843d6762f5c@nixpkgs.nixlore.dev>
References: <253022@nixpkgs.nixlore.dev> <253022.patch.8843d6762f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253022#discussion_r1314316769
X-GitHub-Login: happysalada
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

on top of Dynamic user, should we add a "User = stalwart-mail" ?
Here is my rational for it.
If you make backups for the system with restic or other, then when you need to restore a backup, you need to specify a user that will own the files and folders. Specifying the name with dynamic user works for that case.
