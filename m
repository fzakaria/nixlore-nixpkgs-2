From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GnomeExtensions.Switcher: init at master
Date: Mon, 18 Jan 2021 13:23:40 +0000
Message-ID: <98038.rc559563724@nixpkgs.nixlore.dev>
In-Reply-To: <98038.patch.b23f6e3ecc73@nixpkgs.nixlore.dev>
References: <98038@nixpkgs.nixlore.dev> <98038.patch.b23f6e3ecc73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98038#discussion_r559563724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/switcher/default.nix b/pkgs/desktops/gnome-3/extensions/switcher/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/gnome-shell/extensions
> +    cp -r ./ $out/share/gnome-shell/extensions/${uuid}
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
