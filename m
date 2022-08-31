From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Wed, 31 Aug 2022 13:33:52 +0000
Message-ID: <181478.rc959593516@nixpkgs.nixlore.dev>
In-Reply-To: <181478.patch.7d13ed1a873a@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev> <181478.patch.7d13ed1a873a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#discussion_r959593516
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
> +
> +          ${optionalString (vhost.recommendedTlsSettings) recommendedTlsConfig}

```suggestion
          ${optionalString vhost.recommendedTlsSettings recommendedTlsConfig}
```
