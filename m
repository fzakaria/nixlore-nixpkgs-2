From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: Add auto-updater script
Date: Wed, 21 Sep 2022 15:59:14 +0000
Message-ID: <192265.rc976700243@nixpkgs.nixlore.dev>
In-Reply-To: <192265.patch.0a08b8a83e5c@nixpkgs.nixlore.dev>
References: <192265@nixpkgs.nixlore.dev> <192265.patch.0a08b8a83e5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192265#discussion_r976700243
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -64,4 +64,20 @@ stdenvNoCC.mkDerivation rec {
>      maintainers = with maintainers; [ DAlperin jk ];
>      platforms = builtins.attrNames dists;
>    };
> +
> +  updateScript = writeShellScript "update-bun" ''

You also need to take `writeShellScript` and the other packages as an argument to the package function, otherwise they will not be defined and you will not be even able to do `nix-build -A bun`.

By the way, to test, you can run `nix-shell maintainers/scripts/update.nix --argstr path bun`
