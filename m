From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supersonic: add darwin support
Date: Thu, 12 Oct 2023 11:02:40 +0000
Message-ID: <260484.rc1356654460@nixpkgs.nixlore.dev>
In-Reply-To: <260484.rc1355655387@nixpkgs.nixlore.dev>
References: <260484@nixpkgs.nixlore.dev> <260484.rc1355655387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260484#discussion_r1356654460
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supersonic/package.nix b/pkgs/by-name/su/supersonic/package.nix
> @@ -35,9 +42,18 @@ buildGoModule rec {
> [...]
>      mpv
> +  ] ++ lib.optionals stdenv.isLinux [
>      xorg.libXxf86vm
>      xorg.libX11
> -  ] ++ (glfw3.override { inherit waylandSupport; }).buildInputs;
> +  ]
> +  ++ (builtins.filter (p: !(lib.hasPrefix "apple-framework" p.name))
> +    (glfw3.override { inherit waylandSupport; }).buildInputs)

Fair point, I'm not too fussed either way. I see you've already changed it 👍
