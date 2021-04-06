From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Tue, 06 Apr 2021 11:21:44 +0000
Message-ID: <89572.rc607762309@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc528356008@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc528356008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r607762309
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -211,9 +281,29 @@ in
>          RestrictNamespaces = true;
>          LockPersonality = true;
>          RestrictSUIDSGID = true;
> +
> +        Restart = "always";

It would be better to make those errors appear and are fixed than just restarting a service. At least we must downgrade this to `on-failure` as otherwise the service will be restarted if it terminates with exit 0.

Also you can always add that to your local configuration if you desire that behavior.
