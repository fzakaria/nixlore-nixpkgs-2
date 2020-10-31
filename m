From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic phpmyadmin implementation
Date: Sat, 31 Oct 2020 01:01:32 +0000
Message-ID: <100445.rc515436745@nixpkgs.nixlore.dev>
In-Reply-To: <100445.patch.4bbb2468870b@nixpkgs.nixlore.dev>
References: <100445@nixpkgs.nixlore.dev> <100445.patch.4bbb2468870b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100445#discussion_r515436745
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/phpmyadmin.nix b/nixos/modules/services/web-apps/phpmyadmin.nix
> @@ -0,0 +1,171 @@
> [...]
> +            <Directory "${pkg hostName cfg}">
> +              <FilesMatch "\.php$">
> +                <If "-f %{REQUEST_FILENAME}">
> +                  SetHandler "proxy:unix:${config.services.phpfpm.pools."phpmyadmin-${hostName}".socket}|fcgi://localhost/"
> +                </If>
> +              </FilesMatch>
> +              DirectoryIndex index.php
> +              Require all granted

This line is scary.
