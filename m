From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/honk: init
Date: Sun, 27 Aug 2023 17:10:35 +0000
Message-ID: <249765.rc1306695970@nixpkgs.nixlore.dev>
In-Reply-To: <249765.patch.48de649336a5@nixpkgs.nixlore.dev>
References: <249765@nixpkgs.nixlore.dev> <249765.patch.48de649336a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249765#discussion_r1306695970
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/honk.nix b/nixos/modules/services/web-apps/honk.nix
> @@ -0,0 +1,153 @@
> [...]
> +      description = "Honk server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      bindsTo = [ "honk-initdb.service" ];
> +      preStart = ''
> +        mkdir -p $STATE_DIRECTORY/views
> +        ${lib.optionalString (cfg.extraJS != null) "ln -s ${cfg.extraJS} $STATE_DIRECTORY/views/local.js"}
> +        ${lib.optionalString (cfg.extraCSS != null) "ln -s ${cfg.extraCSS} $STATE_DIRECTORY/views/local.css"}

I am wondering how these two can work. According to the systemd manual, the statedirectory survives a restart of the unit. Therefore, the second time those are created I would expect `ln` to complain because those files already exist. I would assume, that a `ln -fs` is needed here.
