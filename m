From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] paperless-ngx: init at 1.6.0, update NixOS service
Date: Tue, 12 Apr 2022 13:53:52 +0000
Message-ID: <168288.rc848465902@nixpkgs.nixlore.dev>
In-Reply-To: <168288.patch.0977227b8622@nixpkgs.nixlore.dev>
References: <168288@nixpkgs.nixlore.dev> <168288.patch.0977227b8622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168288#discussion_r848465902
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -221,15 +224,18 @@ in
> [...]
> +      wants = [ "paperless-consumer.service" "paperless-web.service" ];
>  
>        preStart = ''
> -        ln -sf ${manage} ${cfg.dataDir}/paperless-ng-manage
> +        ln -sf ${manage} ${cfg.dataDir}/paperless-manage
> +        ${optionalString hasOldSystemState ''
> +          ln -sf ${manage} ${cfg.dataDir}/paperless-ng-manage
> +        ''}

Do we really need the old manage alias? People will probably autocomplete on the CLI anyway.
