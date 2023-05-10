From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 18.5.596 -> 19.5.569
Date: Wed, 10 May 2023 10:37:09 +0000
Message-ID: <230832.rc1189713772@nixpkgs.nixlore.dev>
In-Reply-To: <230832.rc1188635642@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev> <230832.rc1188635642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832#discussion_r1189713772
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
> @@ -1,22 +1,45 @@
> [...]
> +    libICE libSM libXmu libXi libXt libXext libX11 libXrender libXcursor libXfixes
>      libXrender libXcomposite libXdamage libXtst libxcb libXScrnSaver
> -  ]);
> +    libXrandr
> +    libxcb xcbutil xcbutilimage xcbutilrenderutil xcbutilcursor xcbutilkeysyms xcbutilwm
> +  ]) ++ [
> +    make_empty_ocl_in_etc
> +  ];

One per line is what people prefer these days.

IMO it creates _much_ more readable diffs and I don't think it hurts readability. If I see a long vertical stack of package names, I immediately recognise it as a list of buildInputs and can trivially mentally skip it if I don't care about buildInputs right now.
