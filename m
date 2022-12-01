From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mastodon: seperate localDomain from hosting and add webDomain cfg
Date: Thu, 01 Dec 2022 09:48:41 +0000
Message-ID: <200682.rc1036898574@nixpkgs.nixlore.dev>
In-Reply-To: <200682.patch.bdcf58a50277@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev> <200682.patch.bdcf58a50277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682#discussion_r1036898574
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -212,9 +213,29 @@ in {
> [...]
> +          localDomain then a manual web-finger 301 redirect must be
> +          configured. Study https://docs.joinmastodon.org/admin/config/ 
> +          before configuring as this value cannot be changed once other
> +          servers federate with you.
> +        '';
>          example = "social.example.org";
>          type = lib.types.str;
> +        default = cfg.localDomain;

```suggestion
        default = cfg.localDomain;
        defaultText = lib.literalexpression "localDomain";
```
