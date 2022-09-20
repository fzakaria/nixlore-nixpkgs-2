From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Tue, 20 Sep 2022 13:55:37 +0000
Message-ID: <185825.rc975399096@nixpkgs.nixlore.dev>
In-Reply-To: <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r975399096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +      libpng alsa-lib gnutls libjpeg vulkan-loader
> +      speex libopus xorg.libXrandr xorg.libXcursor
> +  ] ++ lib.optionals (pkgName == "fteqw-dedicated") [
> +      gnutls zlib
> +  ] ++ lib.optionals (pkgName == "fteqcc") [
> +      zlib
> +  ];
> +  nativeBuildInputs = with pkgs; lib.optionals (pkgName == "fteqw") [

```suggestion
  nativeBuildInputs = lib.optionals (pkgName == "fteqw") [
```
nativeBuildInputs is usually listed before buildInputs.
