From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: enable sandboxing options
Date: Tue, 03 Jan 2023 17:59:53 +0000
Message-ID: <208780.rc1060827442@nixpkgs.nixlore.dev>
In-Reply-To: <208780.rc1060820887@nixpkgs.nixlore.dev>
References: <208780@nixpkgs.nixlore.dev> <208780.rc1060820887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208780#discussion_r1060827442
X-GitHub-Login: Izorkin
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

When `ProtectKernelTunables` is active, there is an error in the `dhcpcd` log:
```
dhcpcd[14944]: ipv6nd_applyra: Read-only file system
```
