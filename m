From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Wed, 18 Aug 2021 12:37:33 +0000
Message-ID: <130380.rc691195228@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.75473c2d7002@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.75473c2d7002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r691195228
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-settings-daemon/3.38/default.nix b/pkgs/desktops/gnome/core/gnome-settings-daemon/3.38/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    done
> +  '';
> +
> +  postFixup = ''
> +    # So the polkit policy can reference /run/current-system/sw/bin/gsd-backlight-helper
> +    mkdir -p $out/bin
> +    ln -s $out/libexec/gsd-backlight-helper $out/bin/gsd-backlight-helper
> +  '';

Seems that this can also be dropped according to https://github.com/NixOS/nixpkgs/commit/c7cf166533f26a0aca9ce2a68c326af65b1cbb5d.
