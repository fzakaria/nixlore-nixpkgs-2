From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: enable sandboxing options
Date: Tue, 03 Jan 2023 17:52:15 +0000
Message-ID: <208780.rc1060820887@nixpkgs.nixlore.dev>
In-Reply-To: <208780.patch.611b1d53b74a@nixpkgs.nixlore.dev>
References: <208780@nixpkgs.nixlore.dev> <208780.patch.611b1d53b74a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208780#discussion_r1060820887
X-GitHub-Login: blitz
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

nit: For the ones you opt out of, a short comment why would be interesting.
