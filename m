From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Sat, 28 Nov 2020 02:55:56 +0000
Message-ID: <105195.rc531826014@nixpkgs.nixlore.dev>
In-Reply-To: <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev> <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#discussion_r531826014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/eddie-ui/default.nix b/pkgs/applications/networking/eddie-ui/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    sed -i '35 s/-static//' src/App.CLI.Linux.Elevated/build.sh # doesn't build with '-static' option
> +    src/eddie.linux.postbuild.sh "src/App.Forms.Linux/bin/$arch/Release/" ui $arch Release
> +  '';
> +  nativeBuildInputs = [pkgconfig openvpn mono stunnel];
> +  buildInputs = [ which cmake dotnet-sdk gtk2 lzma.dev glibc libappindicator-gtk2.dev
> +                    libselinux libsepol fribidi libthai libdatrie xorg.libXdmcp
> +  ];
> +  installPhase = ''

```suggestion
    libselinux libsepol fribidi libthai libdatrie xorg.libXdmcp
  ]; 

  installPhase = ''
```
