From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: docker: switch to pname+version
Date: Fri, 26 Aug 2022 21:14:00 +0000
Message-ID: <188396.rc956451226@nixpkgs.nixlore.dev>
In-Reply-To: <188396.rc956180218@nixpkgs.nixlore.dev>
References: <188396@nixpkgs.nixlore.dev> <188396.rc956180218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188396#discussion_r956451226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -175,7 +175,8 @@ in
>  
>        systemd.services.docker = {
>          wantedBy = optional cfg.enableOnBoot "multi-user.target";
> -        after = [ "network.target" "docker.socket" ];
> +        after = [ "network.target" "docker.socket" "containerd.service" ];
> +        wants = [ "containerd.service" ];

Yeah, that split was only done upstream in the next major version upgrade and for other distros a longer time.
