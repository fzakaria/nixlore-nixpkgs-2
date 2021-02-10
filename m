From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matomo: point path.geoip2 outside of the nix store.
Date: Wed, 10 Feb 2021 17:15:14 +0000
Message-ID: <100617.rc573917982@nixpkgs.nixlore.dev>
In-Reply-To: <100617.patch.f61d8ceb0a46@nixpkgs.nixlore.dev>
References: <100617@nixpkgs.nixlore.dev> <100617.patch.f61d8ceb0a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100617#discussion_r573917982
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -164,6 +164,7 @@ in {
>              # Copy config folder
>              chmod g+s "${dataDir}"
>              cp -r "${cfg.package}/share/config" "${dataDir}/"
> +            mkdir "${dataDir}/misc"

```suggestion
            mkdir -p "${dataDir}/misc"
```
I'd suggest using `-p` parameter as the `matomo-setup-update.service` now fails if the folder already exists.
