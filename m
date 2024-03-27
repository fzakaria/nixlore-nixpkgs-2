From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio-plugins.obs-backgroundremoval: 0.5.16 -> 1.1.13
Date: Wed, 27 Mar 2024 23:46:19 +0000
Message-ID: <230775.rc1542158235@nixpkgs.nixlore.dev>
In-Reply-To: <230775.patch.c136052f53f7@nixpkgs.nixlore.dev>
References: <230775@nixpkgs.nixlore.dev> <230775.patch.c136052f53f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230775#discussion_r1542158235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
> @@ -2,44 +2,52 @@
> [...]
> +  buildPhase = ''
> +     cd ..
> +     cmake --build build_x86_64 --parallel
> +  '';
> +
> +  installPhase = ''
> +    cmake --install build_x86_64 --prefix "$out"
>    '';

Can't we use cmakeFlags and the normal phases?
