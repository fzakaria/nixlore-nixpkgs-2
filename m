From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: multiple improvements
Date: Wed, 21 Oct 2020 09:06:54 +0000
Message-ID: <100162.rc509114744@nixpkgs.nixlore.dev>
In-Reply-To: <100162.patch.f21ced0bb5cb@nixpkgs.nixlore.dev>
References: <100162@nixpkgs.nixlore.dev> <100162.patch.f21ced0bb5cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100162#discussion_r509114744
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/pcsx2/default.nix b/pkgs/misc/emulators/pcsx2/default.nix
> @@ -1,53 +1,56 @@
> [...]
> -    "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
> -    "-DGTK2_GDKCONFIG_INCLUDE_DIR=${gtk2.out}/lib/gtk-2.0/include"
> -    "-DGTK2_INCLUDE_DIRS=${gtk2.dev}/include/gtk-2.0"
> -    "-DGTK3_API=FALSE"
>    ];
>  
> +  patchPhase = ''
> +    substituteInPlace cmake/BuildParameters.cmake \

Overriding `patchPhase` breaks `patches` field. Use `prePatch` or `postPatch` instead.
