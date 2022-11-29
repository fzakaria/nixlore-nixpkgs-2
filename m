From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iwd: add networks option
Date: Tue, 29 Nov 2022 05:56:10 +0000
Message-ID: <201625.rc1034327947@nixpkgs.nixlore.dev>
In-Reply-To: <201625.patch.66a919e5135e@nixpkgs.nixlore.dev>
References: <201625@nixpkgs.nixlore.dev> <201625.patch.66a919e5135e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201625#discussion_r1034327947
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -74,7 +175,27 @@ in
> [...]
> +
> +    systemd.services.iwd.preStart = mkIf (cfg.networks != {}) (let
> +      ssids = lib.flip lib.mapAttrsToList predefinedNetworks (file: content: {
> +        inherit (content) file;
> +        local = encodeIfNeeded file content.extension;
> +      });
> +    in ''
> +      # Remove all network-configs from `/var/lib/iwd` that are symlinks to a store-path,

It looks like *iwd* will most likely replace these network symlinks during runtime, as *iwd* expects to be able to update these files at runtime.

For WPA2 if `passphrase` is defined while `PreSharedKey` is not, *iwd* recreates the file, adding the `PreSharedKey` field in the security section.

WPA3 is similar, with it adding `SAE-PT-Group19` and `SAE-PT-Group20` fields.


Maybe the directory should be wiped on service restart?
