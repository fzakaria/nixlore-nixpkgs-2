From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: re-add network.target
Date: Thu, 25 Mar 2021 23:11:41 +0000
Message-ID: <117618.rc601896515@nixpkgs.nixlore.dev>
In-Reply-To: <117618.patch.0f4872b4c471@nixpkgs.nixlore.dev>
References: <117618@nixpkgs.nixlore.dev> <117618.patch.0f4872b4c471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117618#discussion_r601896515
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

docker-ce unit:

```
[Unit]                                                                                                                                                                   Description=Docker Application Container Engine
Documentation=https://docs.docker.com
After=network-online.target firewalld.service containerd.service
Wants=network-online.target
Requires=docker.socket containerd.service
```
