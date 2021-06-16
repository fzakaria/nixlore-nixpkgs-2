From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add option to notify users about channel updates
Date: Wed, 16 Jun 2021 15:37:55 +0000
Message-ID: <126987.rc652812127@nixpkgs.nixlore.dev>
In-Reply-To: <126987.patch.dcbaa2087017@nixpkgs.nixlore.dev>
References: <126987@nixpkgs.nixlore.dev> <126987.patch.dcbaa2087017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126987#discussion_r652812127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/check-updates.nix b/nixos/modules/services/system/check-updates.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +        if [ $? -eq 0 ]; then
> +          if ! [ $incoming = $current ]; then
> +            ${cfg.update-available-script}
> +          else
> +            unset incoming
> +            ${cfg.up-to-date-script}
> +          fi

```suggestion
          if [ $incoming != $current ]; then
            unset incoming
            ${cfg.up-to-date-script}
          else
            ${cfg.update-available-script}
          fi
```
