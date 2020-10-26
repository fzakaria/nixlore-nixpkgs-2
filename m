From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Allow unsetting ssl_ciphers
Date: Mon, 26 Oct 2020 05:39:04 +0000
Message-ID: <101737.rc511728445@nixpkgs.nixlore.dev>
In-Reply-To: <101737.patch.924035bb9724@nixpkgs.nixlore.dev>
References: <101737@nixpkgs.nixlore.dev> <101737.patch.924035bb9724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101737#discussion_r511728445
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -86,7 +86,7 @@ let
>        ''}
>  
>        ssl_protocols ${cfg.sslProtocols};
> -      ssl_ciphers ${cfg.sslCiphers};
> +      ${optionalString (cfg.sslCiphers != null) "ssl_ciphers ${cfg.sslCiphers};"}

I see that we still enable tls1.2 in `sslProtocols`. The issue you linked only refers to tls1.3. Should we therefore not keep `ssl_ciphers`?
