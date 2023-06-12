From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Mon, 12 Jun 2023 08:17:11 +0000
Message-ID: <236389.rc1226261984@nixpkgs.nixlore.dev>
In-Reply-To: <236389.rc1223947256@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.rc1223947256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1226261984
X-GitHub-Login: Enzime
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

From my testing, I believe copying is required here as the symlink gets resolved within the VM not on the host side
