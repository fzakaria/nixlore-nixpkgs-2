From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Fri, 06 Jan 2023 19:27:57 +0000
Message-ID: <207534.rc1063721210@nixpkgs.nixlore.dev>
In-Reply-To: <207534.rc1058328938@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.rc1058328938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1063721210
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +    libxmlxx
> +    libyamlcpp
> +    lttng-ust
> +    mesa
> +    nettle
> +    pcre
> +    pcre2
> +    python3Packages.pillow

I looked further into this. I can build it fine with the following dependencies. (Note some added dependencies in `nativeBuildInputs` for cross & `strictDeps = true` to work):
```nix
{
  nativeBuildInputs = [ 
    cmake
    pkg-config
    pythonEnv
    glib # gdbus-codegen
    lttng-ust # lttng-gen-tp
    doxygen
    libxslt
  ];  

  buildInputs = [ 
    boost
    egl-wayland
    freetype
    glib
    glm 
    glog
    libdrm
    libepoxy
    libevdev
    libglvnd
    libinput
    libuuid
    libxcb
    libxkbcommon
    libxmlxx
    libyamlcpp
    lttng-ust
    mesa
    nettle
    udev
    wayland
    xorg.libX11
    xorg.libXcursor
    xorg.xorgproto
  ];
}
```

The following `buildInputs` only silence some warnings from `pkg-config` about dependencies of dependencies being missing. They aren't needed for any re-linking by Mir, they find their way into the final binaries just fine according to `ldd` and the dependencies transitively pull them into the closure anyway, just not into the build environment. I'm slightly in favour of throwing them out so the `buildInputs` *look* abit thinner at the cost of some warnings in the logs but overall I'm impartial to it.

```
    eglexternalplatform
    pcre
    pcre2
    libselinux
    libsepol
    xorg.libXau
    xorg.libXdmcp
    xorg.libXrender
```
