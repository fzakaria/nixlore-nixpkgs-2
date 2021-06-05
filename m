From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail: fix calling ext. applications
Date: Sat, 05 Jun 2021 20:49:35 +0000
Message-ID: <108824.rc646034767@nixpkgs.nixlore.dev>
In-Reply-To: <108824.rc646008398@nixpkgs.nixlore.dev>
References: <108824@nixpkgs.nixlore.dev> <108824.rc646008398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108824#discussion_r646034767
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kmail.nix b/pkgs/applications/kde/kmail.nix
> @@ -19,13 +58,53 @@ mkDerivation {
> [...]
> +    qtscript
> +    qtwebengine
> +    akonadi-import-wizard
> +    kaddressbook
> +    kleopatra
> +    pim-data-exporter
>    ];
> +  outputs = [ "doc" "out" ];

The [documentation](https://nixos.org/manual/nixpkgs/stable/#sec-multiple-outputs-) doesn't really tell much about how to use `outputs`…
If anyone has a deeper understanding of this than me, this might be worth a PR… I just tried to make sense of [`pkgs/build-support/setup-hooks/multiple-outputs.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/multiple-outputs.sh), but I feel like I miss quite some knowledge regarding the internals…

Updated `kmail.nix` according to the suggestion.
