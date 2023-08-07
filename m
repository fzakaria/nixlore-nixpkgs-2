From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Mon, 07 Aug 2023 12:05:25 +0000
Message-ID: <246923.rc1285774464@nixpkgs.nixlore.dev>
In-Reply-To: <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1285774464
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -36,28 +38,166 @@ in {
> [...]
> +                default of `5` for {manpage}`mdoc(7)` and `7` for
> +                {manpage}`man(7)`. Increasing this is not recommended; it may
> +                result in degraded formatting, for example overfull lines or ugly
> +                line breaks. When output is to a pager on a terminal that is less
> +                than 66 columns wide, the default is reduced to three columns.
> +              '';
> +            };
> +            man = lib.mkOption {

```suggestion
            output.man = lib.mkOption {
```
