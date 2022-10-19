From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube: add nginx configuration
Date: Wed, 19 Oct 2022 21:41:41 +0000
Message-ID: <191061.rc999959155@nixpkgs.nixlore.dev>
In-Reply-To: <191061.patch.abdcfec3a0eb@nixpkgs.nixlore.dev>
References: <191061@nixpkgs.nixlore.dev> <191061.patch.abdcfec3a0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191061#discussion_r999959155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -441,6 +452,293 @@ in {
> [...]
> +          extraConfig = ''
> +            proxy_set_header X-Forwarded-For            $proxy_add_x_forwarded_for;
> +            proxy_set_header Host                       $host;
> +            proxy_set_header X-Real-IP                  $remote_addr;
> +            proxy_set_header Upgrade                    $http_upgrade;
> +            proxy_set_header Connection                 'upgrade';
> +
> +            proxy_http_version                          1.1;

Can parts of this be replaced with proxyWebsockets?
