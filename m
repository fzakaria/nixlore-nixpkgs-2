From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Fri, 01 Sep 2023 06:33:11 +0000
Message-ID: <244803.rc1312626857@nixpkgs.nixlore.dev>
In-Reply-To: <244803.patch.6db73f0732e5@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev> <244803.patch.6db73f0732e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#discussion_r1312626857
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,575 @@
> [...]
> +          "-/etc/localtime"
> +        ];
> +      };
> +    };
> +
> +    systemd.services.immich-machine-learning = mkIf mlCfg.enable {
> +      description = "Immich machine learning (Self-hosted photo and video backup solution)";
> +      after = ["network.target"];

Nit: Please add spaces around brackets:

```suggestion
      after = [ "network.target" ];
```
