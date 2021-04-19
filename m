From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 19 Apr 2021 12:13:22 +0000
Message-ID: <119719.rc615793686@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615793686
X-GitHub-Login: aanderse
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

I'm not sure what this is used for, but is there any other database option, and if so, would it make sense to allow it to be configurable?
