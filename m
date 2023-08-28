From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: add `$GDK_PIXBUF_MODULE_FILE` to wrapper
Date: Mon, 28 Aug 2023 06:58:00 +0000
Message-ID: <251452.rc1306990299@nixpkgs.nixlore.dev>
In-Reply-To: <251452.rc1306601180@nixpkgs.nixlore.dev>
References: <251452@nixpkgs.nixlore.dev> <251452.rc1306601180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251452#discussion_r1306990299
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

> that's somehow not being triggered inside the service.

Does the service mean as a systemd service?

The systemd service only includes same basic environment without the desktop ones.  By the way, if you use gnome, gnome can use xdg-autostart to start fcitx5, which should include these environment.
