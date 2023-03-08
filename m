From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Wed, 08 Mar 2023 21:36:59 +0000
Message-ID: <180469.rc1130049260@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1128456722@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1128456722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1130049260
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/authelia.nix b/nixos/modules/services/web-servers/authelia.nix
> @@ -0,0 +1,397 @@
> [...]
> +            Group = instance.group;
> +            ExecStart = "${execCommand} ${configArg}";
> +            Restart = "always";
> +            RestartSec = "5s";
> +            StateDirectory = "authelia-${instance.name}";
> +
> +            # Security options:
> +            AmbientCapabilities = "";

Tried strict and it was happy at least in the vm test. Also added a couple more options from other areas. seemed to all run fine.
After some real world use we might need to tweak these :shrug:
