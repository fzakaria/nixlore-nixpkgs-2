From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: add `$GDK_PIXBUF_MODULE_FILE` to wrapper
Date: Sun, 27 Aug 2023 05:16:47 +0000
Message-ID: <251452.rc1306601180@nixpkgs.nixlore.dev>
In-Reply-To: <251452.patch.b4c3eb3f5f69@nixpkgs.nixlore.dev>
References: <251452@nixpkgs.nixlore.dev> <251452.patch.b4c3eb3f5f69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251452#discussion_r1306601180
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -20,12 +22,18 @@ symlinkJoin {
>      fcitx5-configtool
>    ] ++ addons;
>  
> +  buildInputs = [
> +    gdk-pixbuf

gdk-pixbuf will bring gnome into the dependencies, which isn't used by everyone. The special wrapper for a desktop should not appear in the generic wrapper. Adding a new nixos option under fcitx5 module, configuring this in fcitx5 with checking desktop environment or documenting how to set it with system.environment are better methods.
