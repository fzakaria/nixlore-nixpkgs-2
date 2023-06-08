From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Thu, 08 Jun 2023 20:52:31 +0000
Message-ID: <225877.rc1223537818@nixpkgs.nixlore.dev>
In-Reply-To: <225877.patch.45539f85522d@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.patch.45539f85522d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1223537818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -1,53 +1,77 @@
> [...]
> +              };
> +            });
> +            description = lib.mdDoc "You want that ip-from-header in the nginx setup case. It allows nginx setting the original ip address rather then it being localhost (due to reverse proxying)";
> +          };
> +          rotate-logs = lib.mkOption {
> +            default = false;
> +            type = lib.types.bool;
> +            description = lib.mdDoc "rotate-logs = false; emits keter logs and it's applications to stderr. which allows journald to capture them. Set to true to let keter put the logs in files (useful on non systemd systems)";

This should be multi line. Also the last sentence is creatine more questions for me than solving
