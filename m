From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: init frp module with a test
Date: Fri, 08 Sep 2023 12:44:31 +0000
Message-ID: <253995.rc1319823590@nixpkgs.nixlore.dev>
In-Reply-To: <253995.r1617405042@nixpkgs.nixlore.dev>
References: <253995@nixpkgs.nixlore.dev> <253995.r1617405042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253995#discussion_r1319823590
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp-client.nix b/nixos/modules/services/networking/frp-client.nix
> @@ -0,0 +1,72 @@
> [...]
> +          PrivateUsers = true;
> +          ProtectHostname = true;
> +          ProtectClock = true;
> +          ProtectKernelTunables = true;
> +          ProtectKernelModules = true;
> +          ProtectKernelLogs = true;
> +          ProtectControlGroups = true;
> +          RestrictAddressFamilies = [ "AF_UNIX" "AF_INET AF_INET6" ];

`"AF_INET AF_INET6"` may generate a working service file, but it is wrong from the perspective of nix lang.  I believe it's a typo.
