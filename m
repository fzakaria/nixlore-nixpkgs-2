From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-commander: init at 1.14.3
Date: Sat, 03 Sep 2022 14:35:24 +0000
Message-ID: <183362.rc962161805@nixpkgs.nixlore.dev>
In-Reply-To: <183362.patch.5bda48a78ee1@nixpkgs.nixlore.dev>
References: <183362@nixpkgs.nixlore.dev> <183362.patch.5bda48a78ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183362#discussion_r962161805
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/gnome-commander/default.nix b/pkgs/applications/file-managers/gnome-commander/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    flex
> +    itstool
> +    pkg-config
> +    libxslt
> +    (wrapGAppsHook.override { gtk3 = gtk2; })

Maybe just use `wrapGAppsNoGuiHook` – the only difference is that `wrapGAppsHook` adds `gtk3` and `librsvg` dependency implicitly.
