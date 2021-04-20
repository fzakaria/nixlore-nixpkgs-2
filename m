From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Tue, 20 Apr 2021 11:52:13 +0000
Message-ID: <119719.rc616609835@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615793686@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615793686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r616609835
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,272 @@
> [...]
> +    ${cfg.seafileExtraConf}
> +  '';
> +
> +  seahubSettings = pkgs.writeText "seahub_settings.py" ''
> +    FILE_SERVER_ROOT = '${cfg.serviceUrl}/seafhttp'
> +    DATABASES = {
> +        'default': {
> +            'ENGINE': 'django.db.backends.sqlite3',

Seafile also supports mysql, but I don't plan to use it right now. There may be postgresql support at some point, which I'd be more interested in.
I thought extra DB support could come as another PR?
