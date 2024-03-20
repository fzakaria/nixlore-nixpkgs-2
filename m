From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferdium: add support of wayland
Date: Wed, 20 Mar 2024 15:08:47 +0000
Message-ID: <207076.rc1532259090@nixpkgs.nixlore.dev>
In-Reply-To: <207076.rc1134746568@nixpkgs.nixlore.dev>
References: <207076@nixpkgs.nixlore.dev> <207076.rc1134746568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207076#discussion_r1532259090
X-GitHub-Login: andresilva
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

This is needed because the binary wrapper doesn't support variable expansion which is used below.
