From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: allow tor to read resolv.conf when using resolved
Date: Thu, 10 Mar 2022 19:04:25 +0000
Message-ID: <161818.rc824061729@nixpkgs.nixlore.dev>
In-Reply-To: <161818.rc820900888@nixpkgs.nixlore.dev>
References: <161818@nixpkgs.nixlore.dev> <161818.rc820900888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161818#discussion_r824061729
X-GitHub-Login: Luflosi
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

Under which circumstances could the symlink link to `/run/systemd/resolve/resolv.conf`? I didn't find anything in Nixpkgs.
