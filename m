From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certbot: init
Date: Wed, 14 Sep 2022 10:36:15 +0000
Message-ID: <190826.rc970634960@nixpkgs.nixlore.dev>
In-Reply-To: <190826.patch.1fdb07a4c331@nixpkgs.nixlore.dev>
References: <190826@nixpkgs.nixlore.dev> <190826.patch.1fdb07a4c331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190826#discussion_r970634960
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/certbot.nix b/nixos/modules/security/certbot.nix
> @@ -0,0 +1,70 @@
> [...]
> +      serviceConfig = {
> +        Type = "oneshot";
> +        User = "root";
> +        ExecStart = "${cfg.package}/bin/certbot renew  --quiet --agree-tos";
> +      };
> +    };
> +
> +    systemd.tmpfiles.rules = ["d /etc/letsencrypt 0750 root acme"];

Does the `acme` group exist?
