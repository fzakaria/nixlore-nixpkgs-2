From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: re-add network.target
Date: Fri, 26 Mar 2021 06:21:00 +0000
Message-ID: <117618.rc602040354@nixpkgs.nixlore.dev>
In-Reply-To: <117618.rc601896515@nixpkgs.nixlore.dev>
References: <117618@nixpkgs.nixlore.dev> <117618.rc601896515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117618#discussion_r602040354
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -157,6 +157,7 @@ in
>  
>        systemd.services.docker = {
>          wantedBy = optional cfg.enableOnBoot "multi-user.target";
> +        after = [ "network.target" "docker.socket" ];

We don't have firewalld. We do have containerd.service but I currently fail to see how docker is relating to containerd. We built docker with its own containerd.
