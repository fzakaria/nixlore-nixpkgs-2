From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: 1.5.4 -> 1.5.9
Date: Mon, 08 Nov 2021 09:40:34 +0000
Message-ID: <145039.rc744550935@nixpkgs.nixlore.dev>
In-Reply-To: <145039@nixpkgs.nixlore.dev>
References: <145039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145039#discussion_r744550935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/epoxy/default.nix b/pkgs/development/libraries/epoxy/default.nix
> @@ -1,41 +1,60 @@
> [...]
> +  patches = [ ./libgl-path.patch ];
>  
> -  preConfigure = optionalString stdenv.isDarwin ''
> -    substituteInPlace configure --replace build_glx=no build_glx=yes
> +  postPatch = ''
> +    patchShebangs src/*.py
> +  ''
> +  + optionalString stdenv.isDarwin ''

```suggestion
  '' + optionalString stdenv.isDarwin ''
```
