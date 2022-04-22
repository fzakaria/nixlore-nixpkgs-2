From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3backer: init
Date: Fri, 22 Apr 2022 18:09:14 +0000
Message-ID: <169835.rc856465873@nixpkgs.nixlore.dev>
In-Reply-To: <169835.patch.b934e52be903@nixpkgs.nixlore.dev>
References: <169835@nixpkgs.nixlore.dev> <169835.patch.b934e52be903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169835#discussion_r856465873
X-GitHub-Login: mattchrist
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

Would `network.target` be more appropriate?
