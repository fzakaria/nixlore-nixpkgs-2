From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certbot: init
Date: Wed, 14 Sep 2022 10:39:53 +0000
Message-ID: <190826.rc970638170@nixpkgs.nixlore.dev>
In-Reply-To: <190826.patch.1fdb07a4c331@nixpkgs.nixlore.dev>
References: <190826@nixpkgs.nixlore.dev> <190826.patch.1fdb07a4c331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190826#discussion_r970638170
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/certbot.nix b/nixos/modules/security/certbot.nix
> @@ -0,0 +1,70 @@
> [...]
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.timers.certbot = {
> +      wantedBy = [ "timers.target" ];
> +      timerConfig = {
> +        OnBootSec = "60m";
> +        OnUnitActiveSec = "60m";
> +        Unit = "certbot.service";

Not required because the timer and service share the same name.
