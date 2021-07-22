From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Thu, 22 Jul 2021 00:58:51 +0000
Message-ID: <130105.rc674437043@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc673241053@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc673241053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r674437043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +      name = pname;
> +      exec = binaryName;
> +      icon = pname;
> +      desktopName = "Aether";
> +      genericName = meta.description;
> +      categories = "Network;";
> +      mimeType = "x-scheme-handler/aether";
> +    };

> Can you give a reason why I should do that?

Because it is supposed to be done this way instead of custom cooking the same install steps in all packages that use it.

here you have an example https://github.com/NixOS/nixpkgs/blob/2828164c23a445a7056c6e5ea21274e7b77dcac8/pkgs/applications/graphics/antimony/default.nix#L41-L59

> don't know what copyDesktopItem does but I assume is copies existing files?

It can also copy created items, see the example above.
