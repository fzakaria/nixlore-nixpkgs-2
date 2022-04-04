From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init
Date: Mon, 04 Apr 2022 02:39:50 +0000
Message-ID: <167060.rc841329558@nixpkgs.nixlore.dev>
In-Reply-To: <167060.patch.7d24be4b1434@nixpkgs.nixlore.dev>
References: <167060@nixpkgs.nixlore.dev> <167060.patch.7d24be4b1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167060#discussion_r841329558
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/godns.nix b/nixos/modules/services/misc/godns.nix
> @@ -0,0 +1,182 @@
> [...]
> +
> +    systemd.services.godns = {
> +      description = "GoDNS";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = mkForce {
> +        WorkingDirectory = cfg.dataDir;

I'm not sure. Seems godns won't create or read files in its working directory? Is this `WorkingDirectory` necessary?
