From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: re-add network.target
Date: Fri, 26 Mar 2021 09:11:50 +0000
Message-ID: <117618.rc602122029@nixpkgs.nixlore.dev>
In-Reply-To: <117618.rc601896515@nixpkgs.nixlore.dev>
References: <117618@nixpkgs.nixlore.dev> <117618.rc601896515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117618#discussion_r602122029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -157,6 +157,7 @@ in
>  
>        systemd.services.docker = {
>          wantedBy = optional cfg.enableOnBoot "multi-user.target";
> +        after = [ "network.target" "docker.socket" ];

Docker is the glue to get the containers in containerd running.
I just posted the file for comparison.
