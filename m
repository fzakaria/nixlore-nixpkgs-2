From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] budgie.magpie: init at 0.9.2, replace Mutter with it on Budgie
Date: Thu, 17 Aug 2023 02:10:32 +0000
Message-ID: <249312.rc1296600199@nixpkgs.nixlore.dev>
In-Reply-To: <249312.patch.16e347c83d42@nixpkgs.nixlore.dev>
References: <249312@nixpkgs.nixlore.dev> <249312.patch.16e347c83d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249312#discussion_r1296600199
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/magpie/default.nix b/pkgs/desktops/budgie/magpie/default.nix
> @@ -0,0 +1,171 @@
> [...]
> +  postFixup = ''
> +    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
> +    # TODO: Move this into a directory devhelp can find.
> +    moveToOutput "share/magpie-0/doc" "$devdoc"
> +  '';
> +
> +  # Install udev files into our own tree.
> +  PKG_CONFIG_UDEV_UDEVDIR = "${placeholder "out"}/lib/udev";

I wonder if we should add magpie to `services.udev.packages` in the module (see GNOME and Pantheon for reference) :thinking:
