From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Mon, 24 Jul 2023 05:10:46 +0000
Message-ID: <244326.rc1271753547@nixpkgs.nixlore.dev>
In-Reply-To: <244326.rc1271554746@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.rc1271554746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1271753547
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/default.nix b/pkgs/applications/misc/rtfm/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, gobject-introspection
> +, desktopToDarwinBundle
> +, webkitgtk_6_0
> +, sqlite
> +, gi-crystal
> +}:
> +let
> +  gtk-docs = callPackage ./gtk-docs.nix { };

Like this?
```nix
let
  passthru = {
    gtk-docs = callPackage ./gtk-docs.nix { };
  };
in
```
