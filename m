From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Mon, 08 Jun 2020 13:09:54 +0000
Message-ID: <89572.rc436683725@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc436400661@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc436400661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r436683725
X-GitHub-Login: rissson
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

I could probably include `extraConfig` right after the settings clause as it was done before, but it might conflict with other clauses depending on how previous configuration was done. To avoid any surprises I think it's better to leave it as removed.
