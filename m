From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Sat, 12 Aug 2023 07:16:54 +0000
Message-ID: <246447.rc1292126636@nixpkgs.nixlore.dev>
In-Reply-To: <246447.patch.1a3b7f61b254@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev> <246447.patch.1a3b7f61b254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#discussion_r1292126636
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -7,17 +7,31 @@ let
> [...]
>      systemd.services.invidious = {
>        description = "Invidious (An alternative YouTube front-end)";
>        wants = [ "network-online.target" ];
>        after = [ "network-online.target" ];
>        wantedBy = [ "multi-user.target" ];
>  
> +      preStart = lib.optionalString generateHmac ''
> +        if [[ ! -r "${finalHmacKeyFile}" ]]; then

```suggestion
        if [[ ! -e "${finalHmacKeyFile}" ]]; then
```
The check for it being readable is not necessary, this file should always be readable.
