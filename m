From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: allow tor to read resolv.conf when using resolved
Date: Fri, 11 Mar 2022 15:30:01 +0000
Message-ID: <161818.rc824825393@nixpkgs.nixlore.dev>
In-Reply-To: <161818.rc820900888@nixpkgs.nixlore.dev>
References: <161818@nixpkgs.nixlore.dev> <161818.rc820900888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161818#discussion_r824825393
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

Should I just allow access to the entire directory? Then the `io.systemd.Resolve` socket would also be accessible. Or would it be better to just add `/run/systemd/resolve/resolv.conf` to `BindReadOnlyPaths` instead?
