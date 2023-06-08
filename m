From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Thu, 08 Jun 2023 21:22:29 +0000
Message-ID: <225877.rc1223561311@nixpkgs.nixlore.dev>
In-Reply-To: <225877.rc1223538639@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.rc1223538639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1223561311
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -1,53 +1,77 @@
> [...]
> -        }];
> +      type = lib.types.submodule {
> +        freeformType = yaml.type;
> +        options = {
> +          ip-from-header = lib.mkOption {
> +            default = true;
> +            type = lib.types.bool;
> +            description = lib.mdDoc "You want that ip-from-header in the nginx setup case. It allows nginx setting the original ip address rather then it being localhost (due to reverse proxying)";

keter doesn't neccisarly need to be put behind nginx, it apparantly also has https management.
but since the client (=supercede) already had nginx setup, 
I personally never configured it to be used like that.
