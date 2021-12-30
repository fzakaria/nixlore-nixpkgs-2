From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-text-editor: init at 41.1
Date: Thu, 30 Dec 2021 18:38:03 +0000
Message-ID: <152739.rc776831913@nixpkgs.nixlore.dev>
In-Reply-To: <152739.patch.87b3239e9f73@nixpkgs.nixlore.dev>
References: <152739@nixpkgs.nixlore.dev> <152739.patch.87b3239e9f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152739#discussion_r776831913
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix b/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  postPatch = ''
> +    chmod +x build-aux/meson/postinstall.py
> +    patchShebangs build-aux/meson/postinstall.py
> +  '';
> +
> +  nativeBuildInputs = [
> +    appstream-glib
> +    desktop-file-utils

I have been wondering if it is worth it to validate the appstream and desktop files when they have already been validated upstream. Currently, we include `appstream-glib` and `desktop-file-utils` inconsistently so it might be nice to have a policy on that.
