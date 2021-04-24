From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 24 Apr 2021 22:59:25 +0000
Message-ID: <119719.rc619720419@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615787430@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615787430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r619720419
X-GitHub-Login: schmittlauch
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

The whole provided setup scripts from upstream are very brittle and interactive indeed. My plan was to re-implement all the important parts of setup-seafile-*.py in a more usable way.
As this increases the maintenance burden and might take a while, I'd be okay with moving forward with this hacky approach for a start.
