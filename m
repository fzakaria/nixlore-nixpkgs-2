From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde-rounded-corners: init at unstable-2021-11-06
Date: Mon, 31 Jan 2022 12:20:50 +0000
Message-ID: <144196.rc795616887@nixpkgs.nixlore.dev>
In-Reply-To: <144196.patch.ba40ccec6c9a@nixpkgs.nixlore.dev>
References: <144196@nixpkgs.nixlore.dev> <144196.patch.ba40ccec6c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144196#discussion_r795616887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix b/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  postConfigure = ''
> +    substituteInPlace cmake_install.cmake \
> +      --replace "${kdelibs4support}" "$out"
> +  '';
> +
> +  nativeBuildInputs = [ cmake extra-cmake-modules wrapQtAppsHook ];
> +  buildInputs = [ kwin kdelibs4support epoxy libXdmcp ];

```suggestion
  buildInputs = [ kwin kdelibs4support libepoxy libXdmcp ];
```
