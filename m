From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Fri, 09 Jun 2023 07:29:28 +0000
Message-ID: <236389.rc1223947256@nixpkgs.nixlore.dev>
In-Reply-To: <236389.patch.98d970bc375c@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.patch.98d970bc375c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1223947256
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -166,6 +166,19 @@ let
> [...]
> +      ${lib.optionalString cfg.useHostCerts
> +      ''
> +        mkdir -p "$TMPDIR/certs"
> +
> +        NIX_SSL_CERT_FILE=''${NIX_SSL_CERT_FILE:-/etc/ssl/certs/ca-certificates.crt}
> +
> +        if [ -e "$NIX_SSL_CERT_FILE" ]; then
> +          cp -L "$NIX_SSL_CERT_FILE" "$TMPDIR"/certs/ca-certificates.crt

Is copying required (or better) than symlinking?
