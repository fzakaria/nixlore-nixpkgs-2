From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Sun, 19 Jul 2020 16:10:50 +0000
Message-ID: <93450.rc456926337@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r456926337
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -256,31 +326,33 @@ in {
> [...]
>          createHome = true;
> -        description = "Mediatomb DLNA Server User";
> +        description = "${name} DLNA Server User";
>        };
>      };
>  
> -    networking.firewall = {
> +    networking.firewall.interfaces."${cfg.interface}" = {

I'm a bit uneasy with that one by the way.
It's coming from the commit I started upon.

I don't really know how to deal with the case where the `cfg.interface` is not specified (which is the default case, as empty string...).

Do you have any hints here?

Thanks in advance.
