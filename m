From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate.nix: write /etc/updatedb.conf
Date: Sun, 28 Mar 2021 20:27:04 +0000
Message-ID: <117890.rc602928022@nixpkgs.nixlore.dev>
In-Reply-To: <117890.patch.fc62de204368@nixpkgs.nixlore.dev>
References: <117890@nixpkgs.nixlore.dev> <117890.patch.fc62de204368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117890#discussion_r602928022
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -192,6 +195,19 @@ in {
> [...]
> +      "updatedb.conf" = {
> +        text = ''
> +          PRUNEFS="${lib.concatStringsSep " " cfg.pruneFS}"
> +          PRUNENAMES="${lib.concatStringsSep " " cfg.pruneNames}"
> +          PRUNEPATHS="${lib.concatStringsSep " " cfg.prunePaths}"
> +          PRUNE_BIND_MOUNTSFR="${lib.boolToString cfg.pruneBindMounts}"
> +        '';
> +        mode = "0444";

Why do you need this?
