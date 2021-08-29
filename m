From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.baobab: use strictDeps
Date: Sun, 29 Aug 2021 13:38:33 +0000
Message-ID: <136058.rc698017835@nixpkgs.nixlore.dev>
In-Reply-To: <136058.rc697915127@nixpkgs.nixlore.dev>
References: <136058@nixpkgs.nixlore.dev> <136058.rc697915127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136058#discussion_r698017835
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/baobab/default.nix b/pkgs/desktops/gnome/core/baobab/default.nix
> @@ -26,24 +26,26 @@ stdenv.mkDerivation rec {
> [...]
> +  strictDeps = true;
> +
>    nativeBuildInputs = [
> +    desktop-file-utils
> +    gettext
> +    glib
> +    itstool
> +    libhandy

Hmm, the upstream source code looks normal, it probably is a bug either in some of our setup hooks, meson or vala.

So we either keep it here and add a comment ``Prevents “error: Package `libhandy-1' not found in specified Vala API directories or GObject-Introspection GIR directories”, even though it should only be a runtime dependency.”``

Or do not force `stricteDeps` for now.

Other changes look good.
