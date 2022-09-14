From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certbot: init
Date: Wed, 14 Sep 2022 10:35:50 +0000
Message-ID: <190826.rc970634597@nixpkgs.nixlore.dev>
In-Reply-To: <190826.patch.1fdb07a4c331@nixpkgs.nixlore.dev>
References: <190826@nixpkgs.nixlore.dev> <190826.patch.1fdb07a4c331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190826#discussion_r970634597
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/certbot.nix b/nixos/modules/security/certbot.nix
> @@ -0,0 +1,70 @@
> [...]
> +        Unit = "certbot.service";
> +      };
> +    };
> +
> +    systemd.services.certbot = {
> +      serviceConfig = {
> +        Type = "oneshot";
> +        User = "root";

Why would we run this as `root`? I'm asking this as someone very familiar with `certbot`.
