From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: Add rfc42 settings option
Date: Mon, 21 Aug 2023 17:41:29 +0000
Message-ID: <244626.rc1300450662@nixpkgs.nixlore.dev>
In-Reply-To: <244626.patch.c01874615be3@nixpkgs.nixlore.dev>
References: <244626@nixpkgs.nixlore.dev> <244626.patch.c01874615be3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244626#discussion_r1300450662
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -12,33 +12,38 @@ let
> [...]
> -          ${optionalString (hostOpts.listenAddresses != [ ]) "bind ${concatStringsSep " " hostOpts.listenAddresses}"}
> -          ${optionalString (hostOpts.useACMEHost != null) "tls ${sslCertDir}/cert.pem ${sslCertDir}/key.pem"}
> -          log {
> -            ${hostOpts.logFormat}
> -          }
> -
> -          ${hostOpts.extraConfig}
> +    ''

Please undo the formatting, or at least put it in its own, separate commit. Thanks :)
