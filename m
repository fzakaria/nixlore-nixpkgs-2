From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Thu, 02 Mar 2023 22:56:23 +0000
Message-ID: <211341.rc1123825245@nixpkgs.nixlore.dev>
In-Reply-To: <211341.rc1118123449@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.rc1118123449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1123825245
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    curl
> +    gtk3
> +    webkitgtk
> +  ];
> +
> +  # To add the libraries to the rpath, needed or the program segfaults
> +  NIX_LDFLAGS = "-rpath ${lib.makeLibraryPath buildInputs}";
> +  dontPatchELF = true;

Oh thanks, I thought autopatchelf would only work for pre-built binaries, good to know! Maybe the wrapper adds bash to the closure (unless you used the binary version).
