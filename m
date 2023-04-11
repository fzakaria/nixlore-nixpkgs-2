From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Tue, 11 Apr 2023 05:20:22 +0000
Message-ID: <225274.rc1162312740@nixpkgs.nixlore.dev>
In-Reply-To: <225274.rc1161953694@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.rc1161953694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1162312740
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,401 @@
> [...]
> +          Whether to enable PufferPanel daemon.
> +        '';
> +      };
> +
> +      sftp = {
> +        host = lib.mkOption {
> +          type = lib.types.str;
> +          default = "";

This is an IP address for [`net.Listen`](https://pkg.go.dev/net#Listen).

>For TCP networks, if the host in the address parameter is empty or a literal unspecified IP address, Listen listens on all available unicast and anycast IP addresses of the local system.

I’ll add this to the option description.
