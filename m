From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Tue, 30 Aug 2022 23:23:54 +0000
Message-ID: <187507.rc959011807@nixpkgs.nixlore.dev>
In-Reply-To: <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r959011807
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gamescope.nix b/nixos/modules/programs/gamescope.nix
> @@ -0,0 +1,64 @@
> [...]
> +        owner = "root";
> +        group = "root";
> +        source = "${gamescope}/bin/gamescope";
> +        capabilities = "cap_sys_nice+pie";
> +      };
> +    };
> +
> +    environment.systemPackages = mkIf (!cfg.capSysNice) [ gamescope ];

Does the security wrapper add it to `PATH` if `sysCapNice` is enabled?
