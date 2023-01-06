From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Fri, 06 Jan 2023 16:19:51 +0000
Message-ID: <209192.rc1063577563@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1063481155@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1063481155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1063577563
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,186 @@
> [...]
> +      socketConfig = {
> +        ListenStream="/run/cockpit/wsinstance/https-factory.sock";
> +        Accept=true;
> +        SocketUser="root";
> +        SocketMode="0600";
> +      };
> +    };
> +    systemd.services."cockpit-wsinstance-https-factory@" = { # Translation from $out/lib/systemd/system/cockpit-wsinstance-https-factory@.service

I moved the comments to the line just above the unit to make the lines shorter
