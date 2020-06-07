From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 07 Jun 2020 20:51:41 +0000
Message-ID: <89572.rc436400661@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r436400661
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

Is there anything meaningful you can do with `extraConfig` that can't be achieved with the new config options you have introduced?
