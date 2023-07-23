From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Sun, 23 Jul 2023 22:48:57 +0000
Message-ID: <244477.rc1271572027@nixpkgs.nixlore.dev>
In-Reply-To: <244477.rc1269577994@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev> <244477.rc1269577994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#discussion_r1271572027
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -566,6 +576,27 @@ let
> [...]
> +        inherit (defaultAndText "credentials" {}) default defaultText;
> +        description = lib.mdDoc ''
> +          Environment variables to set for the cert's service for your selected
> +          dnsProvider.
> +          To find out what values you need to set, consult the documentation at
> +          <https://go-acme.github.io/lego/dns/> for the corresponding dnsProvider.
> +          This is an alternative to credentialsFile.
> +          Variables suffixed by "_FILE" are passed securely with `LoadCredential=`.

I'd really suggest focusing on more substantive review suggestions outside of cases of actively egregious/misleading formatting until there is any kind of agreed consensus on formatting rules (and automated tooling to apply and enforce them). There's no consistency about this in-tree and nitpicking about it with the present state of things just adds busywork for contributors without any real benefit.
