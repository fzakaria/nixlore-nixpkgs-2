From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Tue, 20 Apr 2021 20:32:26 +0000
Message-ID: <119719.rc617012523@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615787430@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615787430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r617012523
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,272 @@
> [...]
> +              done
> +              rm ${seahubDir}/media/avatars
> +              cp -rf ${pkgs.python3Packages.seahub}/media/avatars ${seahubDir}/media/
> +              chmod -R 0755 ${seahubDir}/media/avatars
> +              # init database
> +              ${pkgs.python3Packages.seahub}/manage.py migrate
> +              # create admin account
> +              ${pkgs.expect}/bin/expect -c 'spawn ${pkgs.python3Packages.seahub}/manage.py createsuperuser --email=${cfg.adminEmail}; expect "Password: "; send "${cfg.initialAdminPassword}\r"; expect "Password (again): "; send "${cfg.initialAdminPassword}\r"; expect "Superuser created successfully."'

Depends who you ask :eyes:

I'm not saying you have to remove this, but I am suggesting it **might** be beneficial to leave stateful tasks like this out of the module system. The call to `expect` especially got me on this one.

If you do agree, you might consider adding it to the `description` field in `services.seafile.enable`.
