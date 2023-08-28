From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/honk: init
Date: Mon, 28 Aug 2023 04:35:23 +0000
Message-ID: <249765.rc1306897058@nixpkgs.nixlore.dev>
In-Reply-To: <249765.rc1306695970@nixpkgs.nixlore.dev>
References: <249765@nixpkgs.nixlore.dev> <249765.rc1306695970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249765#discussion_r1306897058
X-GitHub-Login: drupol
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

Nice one, fixed!
