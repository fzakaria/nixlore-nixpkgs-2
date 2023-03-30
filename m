From: "Alexis211" <Alexis211@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgautomesh: init at 0.1.0
Date: Thu, 30 Mar 2023 08:46:15 +0000
Message-ID: <223749.rc1152936481@nixpkgs.nixlore.dev>
In-Reply-To: <223749.rc1152840084@nixpkgs.nixlore.dev>
References: <223749@nixpkgs.nixlore.dev> <223749.rc1152840084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223749#discussion_r1152936481
X-GitHub-Login: Alexis211
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wgautomesh.nix b/nixos/modules/services/networking/wgautomesh.nix
> @@ -0,0 +1,140 @@
> [...]
> +        DynamicUser = true;
> +        User = "wgautomesh";
> +        StateDirectory = "wgautomesh";
> +        StateDirectoryMode = "0700";
> +        AmbientCapabilities = "CAP_NET_ADMIN";
> +        CapabilityBoundingSet = "CAP_NET_ADMIN";
> +      };
> +      wantedBy = [ "multi-user.target" ];

That would be nice but I don't know what the corresponding service is. There is no requirement that the wireguard interface be configured using `networking.wireguard.interfaces`, it could also be a wg-quick service or something else, so the systemd unit name might change.
