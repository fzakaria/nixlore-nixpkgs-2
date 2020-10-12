From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-xmpp-alerts: 0.4.2 -> 0.5.1; apply RFC 42
Date: Mon, 12 Oct 2020 07:41:24 +0000
Message-ID: <100274.rc503096787@nixpkgs.nixlore.dev>
In-Reply-To: <100274.patch.41f448f2fcdd@nixpkgs.nixlore.dev>
References: <100274@nixpkgs.nixlore.dev> <100274.patch.41f448f2fcdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100274#discussion_r503096787
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix b/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix
> @@ -2,16 +2,16 @@
> [...]
> -    rev = version;
> -    sha256 = "17aq6v4ahnga82r350kx1y8i7zgikpzmwzaacj7a339kh8hxkh63";
> +    rev = "8b8d148be0bdd1b04c053d2176905bed0f053db9";
> +    sha256 = "0hbhfx9k3rnhxc74idw8mnnv59w83mdq94m1x8hap8n9sc953idi";
>    };
>  
> -  propagatedBuildInputs = with pythonPackages; [ slixmpp prometheus_client pyyaml ];
> +  propagatedBuildInputs = with pythonPackages; [ slixmpp prometheus_client pytz pyyaml ];

This is wrong. You only need pytz during the check phase. You are also missing the `aiohttp` runtime requirement.
