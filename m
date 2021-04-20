From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Tue, 20 Apr 2021 11:56:34 +0000
Message-ID: <119719.rc616612627@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615787430@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615787430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r616612627
X-GitHub-Login: greizgh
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

This can be left to the admin :+1:, how should we document that?
This "initialPassword" pattern is used by [several](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&query=gitlab.initial) [other](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&query=keycloak.initialAdmin) [services](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&query=moodle.initial): is it seen as a bad practice?
