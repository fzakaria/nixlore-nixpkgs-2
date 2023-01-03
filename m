From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: enable sandboxing options
Date: Tue, 03 Jan 2023 18:02:10 +0000
Message-ID: <208780.rc1060829231@nixpkgs.nixlore.dev>
In-Reply-To: <208780.rc1060820887@nixpkgs.nixlore.dev>
References: <208780@nixpkgs.nixlore.dev> <208780.rc1060820887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208780#discussion_r1060829231
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -226,6 +226,38 @@ in
> [...]
> +            ProtectSystem = true;
> +            ProtectHome = true;
> +            PrivateTmp = true;
> +            PrivateDevices = true;
> +            PrivateUsers = false;
> +            ProtectHostname = true;
> +            ProtectClock = true;
> +            ProtectKernelTunables = false;

It would be nice if we had a better method than trial-and-error for determining which hardening settings are okay to enable. Has nobody hardened dhcpcd before?
