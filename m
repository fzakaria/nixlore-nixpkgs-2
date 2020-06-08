From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Mon, 08 Jun 2020 13:21:38 +0000
Message-ID: <89572.rc436694676@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc436400661@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc436400661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r436694676
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -139,10 +248,24 @@ in
> [...]
> +      services.unbound.settings.forward-zone = [{
> +        name = ".";
> +        forward-addr = [ # Your current services.unbound.forwardAddresses ];
> +      }];
> +      If any of those addresses are local addresses (127.0.0.1 or ::1), you must
> +      also set services.unbound.settings.server.do-not-query-localhost to false.
> +    '')
> +    (mkRemovedOptionModule [ "services" "unbound" "extraConfig" ] ''

I don't mean to give the wrong impression: having `extraConfig` is **BAD**. I just want to make sure that `settings` can cover every scenario... and if it cannot we should remedy that :+1:
