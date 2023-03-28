From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic: 3be953161026 -> 0af598651e33
Date: Tue, 28 Mar 2023 04:50:25 +0000
Message-ID: <207248.rc1150023032@nixpkgs.nixlore.dev>
In-Reply-To: <207248.rc1149871961@nixpkgs.nixlore.dev>
References: <207248@nixpkgs.nixlore.dev> <207248.rc1149871961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207248#discussion_r1150023032
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -199,13 +199,43 @@ with lib;
> [...]
> +      '';
> +    };
> +
> +    http3_hq = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Whether to enable HTTP/0.9 protocol negotiation used in QUIC interoperability tests.

Yes, it says so in the Readme - http://hg.nginx.org/nginx-quic/log/tip/README?patch=&amp;linerange=314:315#3c33d39a51d3-l1.124
