From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rlaunch: init at 1.3.13
Date: Sun, 24 Jul 2022 15:06:21 +0000
Message-ID: <139411.rc928272023@nixpkgs.nixlore.dev>
In-Reply-To: <139411.patch.a4d82688b03b@nixpkgs.nixlore.dev>
References: <139411@nixpkgs.nixlore.dev> <139411.patch.a4d82688b03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139411#discussion_r928272023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rlaunch/default.nix b/pkgs/applications/misc/rlaunch/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    # so we have to inject them into rpath below.
> +    libX11
> +    libXft
> +    libXinerama
> +  ];
> +
> +  postFixup = ''
> +    patchelf --set-rpath ${lib.makeLibraryPath buildInputs} $out/bin/rlaunch

```suggestion
    patchelf --set-rpath ${lib.makeLibraryPath [ libX11 libXft libXinerama ]} $out/bin/rlaunch
```
