From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quake3-server: Init
Date: Sat, 06 Feb 2021 16:29:25 +0000
Message-ID: <111951.rc571455022@nixpkgs.nixlore.dev>
In-Reply-To: <111951.patch.064b446fc0c7@nixpkgs.nixlore.dev>
References: <111951@nixpkgs.nixlore.dev> <111951.patch.064b446fc0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111951#discussion_r571455022
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
> @@ -0,0 +1,95 @@
> [...]
> +      serviceConfig = {
> +        DynamicUser = true;
> +        Restart = "always";
> +        WorkingDirectory = home;
> +      };
> +
> +      script = ''
> +        ${pkgs.ioquake3}/ioq3ded.x86_64 +exec nix.cfg

Does this command accept an absolute path for config files? If so, can you avoid the symlink?
