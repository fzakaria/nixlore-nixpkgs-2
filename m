From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matomo: point path.geoip2 outside of the nix store.
Date: Sat, 12 Feb 2022 10:05:13 +0000
Message-ID: <100617.rc805143645@nixpkgs.nixlore.dev>
In-Reply-To: <100617.rc652912511@nixpkgs.nixlore.dev>
References: <100617@nixpkgs.nixlore.dev> <100617.rc652912511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100617#discussion_r805143645
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -164,6 +164,7 @@ in {
>              # Copy config folder
>              chmod g+s "${dataDir}"
>              cp -r "${cfg.package}/share/config" "${dataDir}/"
> +            mkdir -p "${dataDir}/misc"

Yes, we point `path.geoip2` to this directory -- I don't think Matomo calls `mkdir` by itself.
