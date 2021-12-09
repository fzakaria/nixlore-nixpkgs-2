From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: sort files into directories
Date: Thu, 09 Dec 2021 10:10:15 +0000
Message-ID: <149769.rc765639072@nixpkgs.nixlore.dev>
In-Reply-To: <149769.patch.79e66fce1c2b@nixpkgs.nixlore.dev>
References: <149769@nixpkgs.nixlore.dev> <149769.patch.79e66fce1c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149769#discussion_r765639072
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/network-socket.nix b/nixos/modules/virtualisation/podman/network-socket.nix
> @@ -9,6 +9,10 @@ let
>  
>  in
>  {
> +  imports = [
> +    ./network-socket-ghostunnel.nix
> +  ];

This import is unnecessary because it is not a dependency.
There's a dependency relation between the two modules, but it's the other way around: `network-socket-ghostunnel.nix` can not exist without `podman-network-socket.nix`, so it's actually inverted.
