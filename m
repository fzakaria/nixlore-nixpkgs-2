From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Thu, 02 Dec 2021 23:12:21 +0000
Message-ID: <148257.rc761534862@nixpkgs.nixlore.dev>
In-Reply-To: <148257.patch.bed1ee054887@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.patch.bed1ee054887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r761534862
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -189,9 +187,11 @@ stdenv.mkDerivation rec {
> [...]
> -  ] ++ lib.optionals (!stdenv.isLinux) [
> -    "-DUSE_SYSTEMD=OFF"
> -  ] ++ lib.optional (stdenv.isLinux && enableGLES) "-DENABLE_GLES2=ON";
> +  ]
> +  ++ lib.optional (!stdenv.isLinux) "-DUSE_SYSTEMD=OFF"
> +  ++ lib.optional (stdenv.isLinux && enableGLES) "-DENABLE_GLES2=ON"
> +  ++ lib.optional (libsecret == null) "-DUSE_LIBSECRET=OFF"
> +  ;

Could you please use the GNOME style (no `optional`, one value per line) for GNOME packages?

```suggestion
  ] ++ lib.optionals (!stdenv.isLinux) [
    "-DUSE_SYSTEMD=OFF"
  ] ++ lib.optionals (stdenv.isLinux && enableGLES) [
    "-DENABLE_GLES2=ON"
  ] ++ lib.optionals (libsecret == null) [
    "-DUSE_LIBSECRET=OFF"
  ];
```
