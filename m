From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Sun, 17 Jul 2022 18:50:31 +0000
Message-ID: <181863.rc922881449@nixpkgs.nixlore.dev>
In-Reply-To: <181863.r1041171413@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.r1041171413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r922881449
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    sha256 = "KofgdIHCmi0AeF7oQjp+kvkvuPX6+D7o2Z9U35qwJLA=";
> +  };
> +
> +  buildInputs = with xorg; [
> +    fontconfig freetype glib gsettings-desktop-schemas gtk3 jdk11 xorg.libX11
> +    libXrender libXtst libsecret makeWrapper zlib unzip
> +    rsync
> +  ] ++ lib.optional (webkitgtk != null) webkitgtk;

Please import `libX11` directly. Also, looks like rsync and unzip should be in `nativeBuildInputs`. 

Is there a need to use `jdk`? Maybe it would be sufficient to just use `jre`?
