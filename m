From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubo: make the configuration options idempotent
Date: Wed, 09 Nov 2022 12:32:05 +0000
Message-ID: <199731.rc1017876634@nixpkgs.nixlore.dev>
In-Reply-To: <199731.patch.78f357f134f2@nixpkgs.nixlore.dev>
References: <199731@nixpkgs.nixlore.dev> <199731.patch.78f357f134f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199731#discussion_r1017876634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
> @@ -211,6 +232,28 @@ in
> [...]
> +        assertion = !builtins.hasAttr "Identity" cfg.settings;
> +        message = ''
> +          You can't set services.kubo.settings.Identity.
> +          Setting services.kubo.settings.Identity.PeerID would
> +          break the Kubo configuration and setting
> +          services.kubo.settings.Identity.PrivKey would prevent
> +          the daemon from starting with
> +          "Error: setting private key with API is not supported".

```suggestion
          You can't set services.kubo.settings.Identity. Setting services.kubo.settings.Identity.PeerID would break the Kubo configuration
          and setting services.kubo.settings.Identity.PrivKey would prevent the daemon from starting with "Error: setting private key with API is not supported".
```

More important than my formatting change is why? Thats the most interesting part for people and makes them better understand this.
