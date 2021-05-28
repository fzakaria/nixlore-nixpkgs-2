From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add option to remove gnome-panel, auto-generate wmName
Date: Fri, 28 May 2021 10:26:22 +0000
Message-ID: <113957.rc641444026@nixpkgs.nixlore.dev>
In-Reply-To: <113957.rc641336601@nixpkgs.nixlore.dev>
References: <113957@nixpkgs.nixlore.dev> <113957.rc641336601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113957#discussion_r641444026
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -216,20 +216,26 @@ in
> [...]
> +          example = "false";
> +          description = "Whether to enable the standard Metacity GNOME flashback session.";
> +        };
>  
>          customSessions = mkOption {
>            type = types.listOf (types.submodule {
>              options = {
> +              # Deprecated, kept here just to show an error later.

Oh, looks like the [PR allowing that](https://github.com/NixOS/nixpkgs/pull/97023) has been reverted :crying_cat_face:
