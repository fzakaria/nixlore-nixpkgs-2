From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sun, 23 May 2021 11:53:35 +0000
Message-ID: <124055.rc637534349@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637534349
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +            BASE_URL = cfg.server.baseUrl;
> +
> +            MAILER_EMAIL = cfg.mail.email;
> +            SMTP_HOST_ADDR = cfg.mail.smtp.hostAddr;
> +            SMTP_HOST_PORT = toString cfg.mail.smtp.hostPort;
> +            SMTP_RETRIES = toString cfg.mail.smtp.retries;
> +            SMTP_HOST_SSL_ENABLED = boolToString cfg.mail.smtp.enableSSL;
> +            ${if cfg.mail.smtp.user != null then "SMTP_USER_NAME" else null} = cfg.mail.smtp.user;

`mkIf`?
