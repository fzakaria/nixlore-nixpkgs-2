From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3backer: init
Date: Tue, 24 May 2022 17:48:19 +0000
Message-ID: <169835.rc880794532@nixpkgs.nixlore.dev>
In-Reply-To: <169835.rc856465873@nixpkgs.nixlore.dev>
References: <169835@nixpkgs.nixlore.dev> <169835.rc856465873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169835#discussion_r880794532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/s3backer.nix b/nixos/modules/services/network-filesystems/s3backer.nix
> @@ -0,0 +1,97 @@
> [...]
> +          "--size=${mount.size}"
> +          "--filename=${mount.filename}"
> +          "--configFile=${pkgs.writeText "s3backer-${name}-extra.conf" mount.extraOptions}"
> +        ];
> +    in nameValuePair ("s3backer-${name}") {
> +      path = [ cfg.package ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];

Yes, network-online does not mean we really have internet access.
