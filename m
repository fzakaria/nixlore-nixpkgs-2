From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tulip: 5.2.1 -> 5.6.1
Date: Sun, 23 Jan 2022 03:32:40 +0000
Message-ID: <156001.rc790212332@nixpkgs.nixlore.dev>
In-Reply-To: <156001.patch.479ca09609e7@nixpkgs.nixlore.dev>
References: <156001@nixpkgs.nixlore.dev> <156001.patch.479ca09609e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156001#discussion_r790212332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/tulip/default.nix b/pkgs/applications/science/misc/tulip/default.nix
> @@ -1,19 +1,20 @@
> [...]
>    };
>  
> -  buildInputs = [ libxml2 freetype glew libGLU libGL qt4 libjpeg python2 ];
> +  buildInputs = [ libxml2 freetype glew libGLU libGL libjpeg qtbase python3 ];
> +  nativeBuildInputs = [ cmake wrapQtAppsHook ];
>  
> -  nativeBuildInputs = [ cmake makeWrapper ];
> +  qtWrapperArgs = [ ''--prefix PATH : ${lib.makeBinPath [ python3 ]}'' ];

```suggestion
  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ python3 ]}" ];
```
