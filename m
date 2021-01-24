From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: init at 0.2.0
Date: Sun, 24 Jan 2021 10:37:28 +0000
Message-ID: <103288.rc563271906@nixpkgs.nixlore.dev>
In-Reply-To: <103288.rc563219896@nixpkgs.nixlore.dev>
References: <103288@nixpkgs.nixlore.dev> <103288.rc563219896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103288#discussion_r563271906
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/glimpse/wrapper.nix b/pkgs/applications/graphics/glimpse/wrapper.nix
> @@ -0,0 +1,30 @@
> [...]
> +    for each in glimpse-${versionBranch} glimpse-console-${versionBranch}; do
> +      wrapProgram $out/bin/$each \
> +        --set GIMP2_PLUGINDIR "$out/lib/glimpse/2.0" \
> +        --set GIMP2_DATADIR "$out/share/glimpse/2.0" \
> +        --prefix GTK_PATH : "${gnome3.gnome-themes-extra}/lib/gtk-2.0" \
> +        ${toString extraArgs}
> +    done
> +    set +x

This probably got inherited by `pkgs/applications/graphics/gimp/wrapper.nix`. I'll remove it.
