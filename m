From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Mon, 07 Aug 2023 12:04:22 +0000
Message-ID: <246923.rc1285773502@nixpkgs.nixlore.dev>
In-Reply-To: <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1285773502
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -36,28 +38,166 @@ in {
> [...]
> +                determining the manual page search order.
> +                This is not recommended in favor of
> +                {option}`documentation.man.mandoc.manPath`, but if it's needed to
> +                specify the manpath in this way, put
> +                {option}`documentation.man.mandoc.manPath` to an empty list (`[]`).
> +              '';
> +            };
> +            fragment = lib.mkEnableOption (lib.mdDoc ''

Let's prefix them with output which would be my intuition for how man.conf maps to Nix.

```suggestion
            output.fragment = lib.mkEnableOption (lib.mdDoc ''
```
