From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagination: init at 3.6
Date: Sun, 13 Jun 2021 06:39:27 +0000
Message-ID: <126728.rc650478267@nixpkgs.nixlore.dev>
In-Reply-To: <126728.patch.990a17bd02d4@nixpkgs.nixlore.dev>
References: <126728@nixpkgs.nixlore.dev> <126728.patch.990a17bd02d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126728#discussion_r650478267
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/imagination/default.nix b/pkgs/applications/video/imagination/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  preBuild = ''
> +    substituteInPlace src/main-window.c --replace \
> +      'gtk_icon_theme_load_icon(icon_theme,"image", 20, 0, NULL)' \
> +      'gtk_icon_theme_load_icon(icon_theme,"insert-image", 20, 0, NULL)'
> +    substituteInPlace src/main-window.c --replace \
> +      'gtk_icon_theme_load_icon(icon_theme,"sound", 20, 0, NULL)' \
> +      'gtk_icon_theme_load_icon(icon_theme,"audio-x-generic", 20, 0, NULL)'

If I don't do this these two icons are blank in the UI. It seems like current GTK no longer has `image` and `sound`? Is this the right fix?
