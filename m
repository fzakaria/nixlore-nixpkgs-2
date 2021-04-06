From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonzomatic: 2018-03-29 -> 2021-03-07
Date: Tue, 06 Apr 2021 09:49:13 +0000
Message-ID: <118602.rc607705235@nixpkgs.nixlore.dev>
In-Reply-To: <118602.patch.595879fa5544@nixpkgs.nixlore.dev>
References: <118602@nixpkgs.nixlore.dev> <118602.patch.595879fa5544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118602#discussion_r607705235
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bonzomatic/default.nix b/pkgs/applications/editors/bonzomatic/default.nix
> @@ -1,30 +1,38 @@
> [...]
> +    alsaLib fontconfig mesa_glu
> +    libXcursor libXinerama libXrandr xorg.xinput xorg.libXi xorg.libXext
> +  ];
>  
>    postFixup = ''
> -    wrapProgram $out/bin/Bonzomatic --prefix LD_LIBRARY_PATH : "${alsaLib}/lib"
> +    substitute ${./config.json} $out/share/config.json \
> +      --subst-var-by terminus-nerdfont ${terminus-nerdfont}

Files should not be directly copied to `$out/share`, but should preferably be copied to a package-specific directory such as `$out/share/${pname}` to avoid polluting the global `share` directory of profiles that contain multiple software packages (e.g.`/run/current-system/sw/share`).
