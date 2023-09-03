From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: update package, init module, add vm test
Date: Sun, 03 Sep 2023 23:07:15 +0000
Message-ID: <253022.rc1314330655@nixpkgs.nixlore.dev>
In-Reply-To: <253022.rc1314317885@nixpkgs.nixlore.dev>
References: <253022@nixpkgs.nixlore.dev> <253022.rc1314317885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253022#discussion_r1314330655
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +let
> +  cfg = config.services.stalwart-mail;
> +  configFormat = pkgs.formats.toml { };
> +  configFile = configFormat.generate "stalwart-mail.toml" cfg.settings;
> +  dataDir = "/var/lib/stalwart-mail";
> +
> +in {

Stalwart may be used just for IMAP and JMAP, not conflicting with the other SMTP servers in that case.
Same with SMTP and not conflicting with IMAP or JMAP servers,
Same with LMTP, and so on.

I think we can leave it for the services to fail to reserve the same ports.
