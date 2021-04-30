From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 04:53:13 +0000
Message-ID: <121226.rc623608424@nixpkgs.nixlore.dev>
In-Reply-To: <121226.patch.6704ec57101e@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev> <121226.patch.6704ec57101e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#discussion_r623608424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  postInstall = ''
> +    substituteAll ${executable} $out/bin/phosh
> +  '';
> +
> +  # Depends on GSettings schemas in gnome-shell
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix XDG_DATA_DIRS : "${pkgs.gnome3.gnome-shell}/share/gsettings-schemas/${pkgs.gnome3.gnome-shell.name}"

```suggestion
      --prefix XDG_DATA_DIRS : "${gnome3.gnome-shell}/share/gsettings-schemas/${gnome3.gnome-shell.name}"
```
