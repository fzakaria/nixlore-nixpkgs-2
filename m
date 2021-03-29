From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate.nix: write /etc/updatedb.conf
Date: Mon, 29 Mar 2021 08:27:35 +0000
Message-ID: <117890.rc603102094@nixpkgs.nixlore.dev>
In-Reply-To: <117890.rc602928022@nixpkgs.nixlore.dev>
References: <117890@nixpkgs.nixlore.dev> <117890.rc602928022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117890#discussion_r603102094
X-GitHub-Login: milahu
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

to mark the file as read-only
