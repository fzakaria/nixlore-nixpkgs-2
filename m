From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 30 Jan 2024 01:07:44 +0000
Message-ID: <251687.rc1470448046@nixpkgs.nixlore.dev>
In-Reply-To: <251687.patch.5f020a4166ea@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.patch.5f020a4166ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1470448046
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    makeWrapper ${lib.getExe nodejs} $out/bin/cryptpad \
> +      --add-flags "$out_cryptpad/server.js" \
> +      --run "for d in customize.dist lib www; do ln -sf $out_cryptpad/\$d .; done" \
> +      --run "if ! [ -e customize ] || [ -L customize ]; then ln -sf $out_cryptpad/customize .; fi"
> +
> +    # It also somehow expects node_modules to be available through www/components,
> +    # so we make that one link.
> +    ln -s ../node_modules "$out_cryptpad/www/components"

All of this hacking around feels like `postFixup`.
