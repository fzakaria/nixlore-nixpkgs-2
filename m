From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: include and utilize systemd service from upstream
Date: Thu, 25 Nov 2021 03:41:42 +0000
Message-ID: <147305.rc756550815@nixpkgs.nixlore.dev>
In-Reply-To: <147305.rc756539523@nixpkgs.nixlore.dev>
References: <147305@nixpkgs.nixlore.dev> <147305.rc756539523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147305#discussion_r756550815
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
> @@ -15,6 +23,10 @@ buildGoModule rec {
>  
>    vendorSha256 = "sha256-NomgHqIiugSISbEtvIbJDn5GRn6Dn72adLPkAvLbUQU=";
>  
> +  postInstall = ''
> +    install -Dm644 ${dist}/init/caddy.service ${dist}/init/caddy-api.service -t $out/lib/systemd/system

Should we not include the `caddy.service` file though rather than the `caddy-api.service` ?
