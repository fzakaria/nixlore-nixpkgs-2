From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: wait for network before starting container
Date: Wed, 31 Aug 2022 18:51:05 +0000
Message-ID: <188795.rc959913277@nixpkgs.nixlore.dev>
In-Reply-To: <188795.patch.995853d13c53@nixpkgs.nixlore.dev>
References: <188795@nixpkgs.nixlore.dev> <188795.patch.995853d13c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188795#discussion_r959913277
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -229,7 +229,7 @@ let
>      dependsOn = map (x: "${cfg.backend}-${x}.service") container.dependsOn;
>    in {
>      wantedBy = [] ++ optional (container.autoStart) "multi-user.target";
> -    after = lib.optionals (cfg.backend == "docker") [ "docker.service" "docker.socket" ] ++ dependsOn;
> +    after = lib.optionals (cfg.backend == "docker") [ "docker.service" "docker.socket" ] ++ lib.optionals (container.imageFile != null) [ "network-online.target" ] ++ dependsOn;

The dependency between imageFile and target is not obvious. Can you please add a comment.
