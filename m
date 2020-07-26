From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinc: allow configuration of RSA private key file
Date: Sun, 26 Jul 2020 12:37:58 +0000
Message-ID: <93538.rc460522502@nixpkgs.nixlore.dev>
In-Reply-To: <93538.rc460516981@nixpkgs.nixlore.dev>
References: <93538@nixpkgs.nixlore.dev> <93538.rc460516981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93538#discussion_r460522502
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
> @@ -170,12 +179,15 @@ in
> [...]
>              [ -f "/etc/tinc/${network}/ed25519_key.priv" ] || tinc -n ${network} generate-ed25519-keys
>            ''}
> -            # Otherwise use RSA keys
> +          ${if data.rsaPrivateKeyFile != null then "  # RSA Keyfile managed by nix" else ''
>              [ -f "/etc/tinc/${network}/rsa_key.priv" ] || tinc -n ${network} generate-rsa-keys 4096
> +          ''}
> +            # In case there isn't anything to do
> +            true

If `data.rsaed25519PrivateKeyFile != null && data.rsaPrivateKeyFile != null`, then the then block would be empty, which is not permitted in bash. Therefore the noop.
