From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2raya: init at 2.0.0
Date: Thu, 08 Dec 2022 06:40:57 +0000
Message-ID: <204807.rc1042978860@nixpkgs.nixlore.dev>
In-Reply-To: <204807.patch.08d651764f59@nixpkgs.nixlore.dev>
References: <204807@nixpkgs.nixlore.dev> <204807.patch.08d651764f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204807#discussion_r1042978860
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -0,0 +1,32 @@
> [...]
> +        After = [ "network.target" "nss-lookup.target" "iptables.service" "ip6tables.service" ];
> +        Wants = [ "network.target" ];
> +      };
> +
> +      serviceConfig = {
> +        User = "root";
> +        ExecStart = "${pkgs.v2raya}/bin/v2rayA --log-disable-timestamp";
> +        LimitNPROC = 500;

```suggestion
        Environment = [ "V2RAYA_LOG_FILE=/var/log/v2raya/v2raya.log" ];
        LimitNPROC = 500;
```

https://github.com/v2rayA/v2rayA/blob/feat_v5/install/universal/v2raya.service#L13
