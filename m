From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Thu, 02 Mar 2023 15:18:38 +0000
Message-ID: <211341.rc1123268178@nixpkgs.nixlore.dev>
In-Reply-To: <211341.rc1118123449@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.rc1118123449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1123268178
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

Well as I understand rpath is supposed to be cleaner than `LD_LIBRARY_LOAD` no? (e.g. it works with setuid binaries, doesn't need wrapper, works for standalone libraries…). It's just that by default nix over-optimizes the rpath without `dontPatchELF`. Also, the wrapper would not work for the stand-alone libraries (lv2 plugins).
