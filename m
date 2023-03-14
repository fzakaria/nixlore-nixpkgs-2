From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferdium: add support of wayland
Date: Tue, 14 Mar 2023 00:28:22 +0000
Message-ID: <207076.rc1134746568@nixpkgs.nixlore.dev>
In-Reply-To: <207076.patch.f3fbb7e5fcf0@nixpkgs.nixlore.dev>
References: <207076@nixpkgs.nixlore.dev> <207076.patch.f3fbb7e5fcf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207076#discussion_r1134746568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
> @@ -24,19 +24,25 @@
> [...]
>    inherit pname version src meta;
>  
>    # Don't remove runtime deps.
>    dontPatchELF = true;
> +  dontStrip = true;
>  
> -  nativeBuildInputs = [ autoPatchelfHook makeWrapper wrapGAppsHook dpkg ];
> +  nativeBuildInputs = [ patchelf (wrapGAppsHook.override { inherit makeWrapper; }) dpkg ];

Why are we overwriting wrapGappsHook?
