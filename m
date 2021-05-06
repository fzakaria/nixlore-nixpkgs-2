From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 18:41:55 +0000
Message-ID: <121895.rc627676606@nixpkgs.nixlore.dev>
In-Reply-To: <121895.rc627637715@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.rc627637715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627676606
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/6tunnel.nix b/nixos/modules/services/networking/6tunnel.nix
> @@ -0,0 +1,112 @@
> [...]
> +          '';
> +          Restart = "always";
> +          RuntimeMaxSec = mkIf (tunnel.restart != null) tunnel.restart;
> +
> +          # Hardening options, sorted by occurrence in https://www.freedesktop.org/software/systemd/man/systemd.exec.html
> +          ProtectProc = "invisible";
> +          DynamicUser = true;
> +          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];

Oh, my mistake. I was doing some tests and forgot to remove it, it is in fact not needed. But for some reason I needed `PrivateUsers = false;` which is really weird...
The home-assistant module explains it this way: `PrivateUsers = false; # prevents gaining capabilities in the host namespace`.
