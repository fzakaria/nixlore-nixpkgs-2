From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Thu, 02 Mar 2023 15:57:26 +0000
Message-ID: <211341.rc1123331032@nixpkgs.nixlore.dev>
In-Reply-To: <211341.rc1118123449@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.rc1118123449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1123331032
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

Ok thanks, but I agree, it make sense to try to reduce the closure size, espetially when it is more than 500M. Just, my reason to prefer `NIX_LDFLAGS = "-rpath…"` over manually calling `patchelf` is that it is easy with the last method to forget some files to patch (especially if the library is getting new plugins format later).
