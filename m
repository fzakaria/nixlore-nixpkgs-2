From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: allow tor to read resolv.conf when using resolved
Date: Mon, 07 Mar 2022 16:51:17 +0000
Message-ID: <161818.rc820900888@nixpkgs.nixlore.dev>
In-Reply-To: <161818.patch.3c63da7cf874@nixpkgs.nixlore.dev>
References: <161818@nixpkgs.nixlore.dev> <161818.patch.3c63da7cf874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161818#discussion_r820900888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -1008,7 +1008,7 @@ in
>          #InaccessiblePaths = [ "-+${runDir}/root" ];
>          UMask = "0066";
>          BindPaths = [ stateDir ];
> -        BindReadOnlyPaths = [ storeDir "/etc" ];
> +        BindReadOnlyPaths = [ storeDir "/etc" ] ++ lib.optional config.services.resolved.enable "/run/systemd/resolve/stub-resolv.conf";

It could also be ``/run/systemd/resolve/resolv.conf``. I think we should fix it once when not using the stub-resolve, too.
