From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Fri, 20 Nov 2020 20:19:09 +0000
Message-ID: <104094.rc527949081@nixpkgs.nixlore.dev>
In-Reply-To: <104094.rc527925034@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev> <104094.rc527925034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#discussion_r527949081
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -155,6 +155,9 @@ in
>        users.groups.docker.gid = config.ids.gids.docker;
>        systemd.packages = [ cfg.package ];
>  
> +      # TODO: remove once docker 20.10 is released
> +      systemd.enableUnifiedCgroupHierarchy = false;

We don't know yet if docker 20.10 really works. I'm happy to take a closer look at this once it is in Nixpkgs. There currently is no docker working with enabled unified cgroup hierarchy, so I'm not much in favor of code for the eventuality of it being there ;-)
