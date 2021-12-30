From: "Cogitri" <Cogitri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-text-editor: init at 41.1
Date: Thu, 30 Dec 2021 22:37:30 +0000
Message-ID: <152739.rc776883170@nixpkgs.nixlore.dev>
In-Reply-To: <152739.rc776831913@nixpkgs.nixlore.dev>
References: <152739@nixpkgs.nixlore.dev> <152739.rc776831913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152739#discussion_r776883170
X-GitHub-Login: Cogitri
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

IMHO it's worth to test them - it takes a second or so to do so and some upstreams don't test for this in CI.
