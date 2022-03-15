From: "GustavoPeredo" <GustavoPeredo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Tue, 15 Mar 2022 20:03:14 +0000
Message-ID: <141583.rc827364538@nixpkgs.nixlore.dev>
In-Reply-To: <141583.rc827324336@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.rc827324336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r827364538
X-GitHub-Login: GustavoPeredo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/preload.nix b/nixos/modules/programs/preload.nix
> @@ -0,0 +1,172 @@
> [...]
> +            memcached = 0;
> +          };
> +          system = {
> +            doscan = "true";
> +            dopredict = "true";
> +            autosave = 3600;
> +            mapprefix = "/run/current-system/sw/share;/run/current-system/sw/lib;!/";
> +            exeprefix = "!/run/current-system/sw/sbin/;/run/current-system/sw/bin;!/";

They are following expected behavior, but it would be more useful if the nix store was added to these paths.
