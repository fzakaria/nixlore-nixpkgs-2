From: "paroxp" <paroxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prowlarr: add package and datadir options
Date: Sun, 12 Feb 2023 13:35:49 +0000
Message-ID: <215817.rc1103804481@nixpkgs.nixlore.dev>
In-Reply-To: <215817.rc1103717843@nixpkgs.nixlore.dev>
References: <215817@nixpkgs.nixlore.dev> <215817.rc1103717843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215817#discussion_r1103804481
X-GitHub-Login: paroxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -11,11 +11,26 @@ in
>      services.prowlarr = {
>        enable = mkEnableOption (lib.mdDoc "Prowlarr");
>  
> +      dataDir = mkOption {
> +        type = types.str;
> +        default = "/var/lib/prowlarr/.config/Prowlarr";

Technically, it doesn't have to. It doesn't even matter... In fact, the official docs also mention `/var/lib/prowlarr` so, I am being weird here.

I have however, attempted to normalise it with the line of `sonarr` and `radarr` for convinience of navigation. For instance:

```
/var/lib/sonarr/.config/NzbDrone/config.xml
/var/lib/radarr/.config/Radarr/config.xml
/var/lib/prowlarr/config.xml
```

I'll be happy to reset the default value to the original if you'd rather not break the user experience.
