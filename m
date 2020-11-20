From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Fri, 20 Nov 2020 19:27:36 +0000
Message-ID: <104094.rc527925034@nixpkgs.nixlore.dev>
In-Reply-To: <104094.patch.d22b3ed4bcd2@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev> <104094.patch.d22b3ed4bcd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#discussion_r527925034
X-GitHub-Login: andir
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

Would it make sense to make this conditional on the docker version? Users can set the docker package at runtime and defaulting this to the right version automatically might be a nice perk that we can implement rather quickly in NixOS?
