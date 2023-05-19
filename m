From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Fri, 19 May 2023 14:45:26 +0000
Message-ID: <231684.rc1199049781@nixpkgs.nixlore.dev>
In-Reply-To: <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1199049781
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,406 @@
> [...]
> +        ] ++ lib.optionals (cfg.settings.database.backend == "mysql") [
> +          "mysql.service"
> +        ];
> +        wantedBy = [
> +          "multi-user.target"
> +        ];
> +        preStart = ''
> +          mkdir -p $STATE_DIRECTORY/media

`StateDirectory = [ "pretalx" "pretalx/media" ];` should work now I believe (it was a systemd bug which is fixed since a while)
