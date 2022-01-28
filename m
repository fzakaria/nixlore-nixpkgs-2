From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Fri, 28 Jan 2022 11:58:54 +0000
Message-ID: <157087.rc794443252@nixpkgs.nixlore.dev>
In-Reply-To: <157087.patch.614a2926b273@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.patch.614a2926b273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r794443252
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdrmerge/default.nix b/pkgs/applications/graphics/hdrmerge/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    "-DALGLIB_DIR:PATH=${alglib}"
> +  ];
> +
> +  patches = [
> +    # patch FindAlglib.cmake to respect ALGLIB_DIR
> +    # see https://github.com/jcelaya/hdrmerge/pull/213
> +    ./patch-hdrmerge-CMake.patch
> +  ];

Use fetchpatch instead
