From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: init at unstable-2021-04-08
Date: Wed, 14 Apr 2021 11:58:00 +0000
Message-ID: <119387.rc613181868@nixpkgs.nixlore.dev>
In-Reply-To: <119387.patch.3943b3ddf21b@nixpkgs.nixlore.dev>
References: <119387@nixpkgs.nixlore.dev> <119387.patch.3943b3ddf21b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119387#discussion_r613181868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  buildInputs = [ wayland xwayland wayland-protocols wlroots pixman
> +    libxkbcommon pixman udev libevdev libX11 libGL
> +  ];
> +
> +  preBuild = "export HOME=$TMPDIR;";
> +  installPhase = "zig build -Drelease-safe -Dxwayland -Dman-pages --prefix $out install";

```suggestion
  preBuild = ''
    export HOME=$TMPDIR
  '';

  installPhase = ''
    zig build -Drelease-safe -Dxwayland -Dman-pages --prefix $out install
  '';
```
