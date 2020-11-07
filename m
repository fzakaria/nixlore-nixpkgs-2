From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Reorganize windowmaker dockapps
Date: Sat, 07 Nov 2020 03:25:48 +0000
Message-ID: <103050.rc519089415@nixpkgs.nixlore.dev>
In-Reply-To: <103050.patch.04e33d64aaf0@nixpkgs.nixlore.dev>
References: <103050@nixpkgs.nixlore.dev> <103050.patch.04e33d64aaf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103050#discussion_r519089415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/windowmaker/dockapps/libdockapp.nix b/pkgs/applications/window-managers/windowmaker/dockapps/libdockapp.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +
> +  buildInputs = [ libX11 libXext libXpm fontutil mkfontdir ];
> +
> +  postUnpack = "sourceRoot=\${sourceRoot}/${pname}";
> +
> +  # There is a bug on --with-font
> +  configureFlags = [ "--with-examples=no" "--with-font=no" ];

```suggestion
  configureFlags = [
    "--with-examples=no"
    "--with-font=no"
  ];
```
