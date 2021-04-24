From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 24 Apr 2021 22:14:23 +0000
Message-ID: <119719.rc619716291@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615793686@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615793686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r619716291
X-GitHub-Login: schmittlauch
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

I'd be willing to work on further DB support, especially mysql.
