From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] POC: devShell interface
Date: Mon, 27 Nov 2023 16:37:22 +0000
Message-ID: <206728.rc1406441511@nixpkgs.nixlore.dev>
In-Reply-To: <206728.patch.628563aa5763@nixpkgs.nixlore.dev>
References: <206728@nixpkgs.nixlore.dev> <206728.patch.628563aa5763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206728#discussion_r1406441511
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/devShell.nix b/pkgs/stdenv/devShell.nix
> @@ -0,0 +1,30 @@
> [...]
> +assert drv?drvPath && drv.type or null == "derivation";
> +
> +# TODO: fork and improve nix-shell logic
> +(pkgs.buildPackages.writeScriptBin "devShell" ''
> +  #!${pkgs.buildPackages.runtimeShell}
> +
> +  # TODO replicate in bash
> +  exec ${pkgs.buildPackages.nix}/bin/nix-shell ${builtins.unsafeDiscardOutputDependency drv.drvPath}

See `streamNixShellImage` for how to do this kind of thing.
