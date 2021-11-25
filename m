From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-mirror: init at 0.5.0
Date: Thu, 25 Nov 2021 11:47:54 +0000
Message-ID: <147297.rc756819613@nixpkgs.nixlore.dev>
In-Reply-To: <147297.patch.b71ed45cfc40@nixpkgs.nixlore.dev>
References: <147297@nixpkgs.nixlore.dev> <147297.patch.b71ed45cfc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147297#discussion_r756819613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-mirror/default.nix b/pkgs/tools/wayland/wl-mirror/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  postUnpack = ''
> +    (
> +      cd "$sourceRoot"
> +      sed -i 's@WL_PROTOCOL_DIR "/usr@WL_PROTOCOL_DIR "${wayland-protocols}@g' CMakeLists.txt
> +      sed -i 's@WLR_PROTOCOL_DIR "/usr@WLR_PROTOCOL_DIR "${wlr-protocols}@g' CMakeLists.txt
> +    )
> +  '';

```suggestion
  postPatch = ''
    sed -i 's@WL_PROTOCOL_DIR "/usr@WL_PROTOCOL_DIR "${wayland-protocols}@g' CMakeLists.txt
    sed -i 's@WLR_PROTOCOL_DIR "/usr@WLR_PROTOCOL_DIR "${wlr-protocols}@g' CMakeLists.txt
  '';
```

Also substituteInPlace warns when the pattern no longer matches.
