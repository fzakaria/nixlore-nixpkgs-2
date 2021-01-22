From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.fuzzy-app-search: init at 4
Date: Fri, 22 Jan 2021 01:29:40 +0000
Message-ID: <110017.rc562310001@nixpkgs.nixlore.dev>
In-Reply-To: <110017.patch.b5fed71c86e5@nixpkgs.nixlore.dev>
References: <110017@nixpkgs.nixlore.dev> <110017.patch.b5fed71c86e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110017#discussion_r562310001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/fuzzy-app-search/default.nix b/pkgs/desktops/gnome-3/extensions/fuzzy-app-search/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [ glib ];
> +
> +  patches = [ ./fix-desktop-file-paths.patch ];
> +
> +  makeFlags = [ "INSTALL_PATH=$(out)/share/gnome-shell/extensions" ];
> +
> +  meta = with stdenv.lib; {

stdenv.lib is deprecated. Please replace it with just lib.
