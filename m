From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Wed, 31 Aug 2022 13:35:37 +0000
Message-ID: <181478.rc959595540@nixpkgs.nixlore.dev>
In-Reply-To: <181478.patch.7d13ed1a873a@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev> <181478.patch.7d13ed1a873a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#discussion_r959595540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -323,6 +325,12 @@ let
>              ssl_conf_command Options KTLS;
>            ''}
>  
> +          ${optionalString (vhost.sslProtocols != null) "ssl_protocols ${vhost.sslProtocols};"}
> +          ${optionalString (vhost.sslCiphers != null) "ssl_ciphers ${vhost.sslCiphers};"}
> +          ${optionalString (vhost.sslDhparam != null) "ssl_dhparam ${vhost.sslDhparam};"}

Right now this would go to extraConfig and we should rather convert this to freeform settings instead of adding more single configuration options.
