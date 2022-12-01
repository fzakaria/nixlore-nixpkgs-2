From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mastodon: seperate localDomain from hosting and add webDomain cfg
Date: Thu, 01 Dec 2022 02:23:02 +0000
Message-ID: <200682.rc1036629840@nixpkgs.nixlore.dev>
In-Reply-To: <200682.patch.bdcf58a50277@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev> <200682.patch.bdcf58a50277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682#discussion_r1036629840
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -212,9 +213,27 @@ in {
> [...]
> +        type = lib.types.str;
> +      };
> +
> +      webDomain = lib.mkOption {
> +        description = lib.mdDoc ''
> +          The web domain serving your Mastodon instance. If different to
> +          localDomain then a manual web-finger 301 redirect must be
> +          configured. See https://docs.joinmastodon.org/admin/config/

```suggestion
          configured. Study https://docs.joinmastodon.org/admin/config/ before configuring
          as this value cannot be changed once other servers federate
          with you.
```
