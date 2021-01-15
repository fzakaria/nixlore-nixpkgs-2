From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 15 Jan 2021 02:25:07 +0000
Message-ID: <109414.rc557822416@nixpkgs.nixlore.dev>
In-Reply-To: <109414.rc557799534@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.rc557799534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r557822416
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -0,0 +1,130 @@
> [...]
> +      description = "galene";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ pkgs.galene ];
> +
> +      preStart =
> +        ''
> +          mkdir -m 0700 -p ${cfg.stateDir}

I feel meh with this solution, at least, it would be great to just look if `cfg.stateDir` starts with `/var/lib` and use `StateDirectory` in this case, otherwise, just letting the sysadmin create the folder themselves.
