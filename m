From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Tue, 30 Mar 2021 13:39:24 +0000
Message-ID: <113940.rc604105424@nixpkgs.nixlore.dev>
In-Reply-To: <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r604105424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee/bee-clef.nix b/nixos/modules/services/networking/bee/bee-clef.nix
> @@ -0,0 +1,203 @@
> [...]
> +          };
> +        in [ bee-clef-cli-tools ];
> +
> +      systemd.tmpfiles.rules = (concatLists (genList makeSystemdTmpfilesEntry instanceCount))
> +                               ++
> +                               [
> +                                 "d '${cfg.dataDir}/'         0750 ${cfg.user} ${cfg.group}"
> +                               ];

```suggestion
      systemd.tmpfiles.rules = (concatLists (genList makeSystemdTmpfilesEntry instanceCount))
        ++ [
          "d '${cfg.dataDir}/'         0750 ${cfg.user} ${cfg.group}"
        ];
```
