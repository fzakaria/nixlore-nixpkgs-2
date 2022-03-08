From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: init at 0.0.10
Date: Tue, 08 Mar 2022 00:02:33 +0000
Message-ID: <162984.rc821208360@nixpkgs.nixlore.dev>
In-Reply-To: <162984.patch.ceedfe8c21f2@nixpkgs.nixlore.dev>
References: <162984@nixpkgs.nixlore.dev> <162984.patch.ceedfe8c21f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162984#discussion_r821208360
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    libxkbcommon
> +    xorg.xcbutil
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXrandr
> +    xorg.libXi
> +  ];
> +

```suggestion

  # Add missing vulkan dependency to rpath
  preFixup = ''
    patchelf --add-needed libvulkan.so.1 $out/bin/lapce
  '';

```
