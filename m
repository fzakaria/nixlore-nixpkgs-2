From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] net-cpp: init at 3.1.0
Date: Mon, 27 Nov 2023 13:14:07 +0000
Message-ID: <260869.rc1406141000@nixpkgs.nixlore.dev>
In-Reply-To: <260869.rc1406085043@nixpkgs.nixlore.dev>
References: <260869@nixpkgs.nixlore.dev> <260869.rc1406085043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260869#discussion_r1406141000
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/net-cpp/package.nix b/pkgs/by-name/ne/net-cpp/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  ];
> +
> +  postPatch = if finalAttrs.doCheck then ''
> +    # Use wrapped python. Removing just the /usr/bin doesn't seem to work?
> +    substituteInPlace tests/httpbin.h.in \
> +      --replace '/usr/bin/python3' '${lib.getExe pythonEnv}'
> +  '' else ''
> +    sed -i CMakeLists.txt -e '/add_subdirectory(tests)/d'

Personal preference is `substituteInPlace` when I actually want to just make a change, and `sed` with `/d` or `/a new thing here` for deletions & additions respectively.

Either way, I'll prolly just upstream an option to make the tests optional and `fetchpatch` it instead, i.e. https://gitlab.com/ubports/development/core/lomiri-download-manager/-/merge_requests/23. Just need to find the time to actually do it.
