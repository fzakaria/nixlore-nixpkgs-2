From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Thu, 02 Mar 2023 15:50:31 +0000
Message-ID: <211341.rc1123320151@nixpkgs.nixlore.dev>
In-Reply-To: <211341.rc1118123449@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.rc1118123449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1123320151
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

Oh I understand better the issue, thanks. Then maybe it's just a bad idea to add rpath on the whole build input (I only recommended that for its simplicity, and to be sure we forgot no important libraries (hard to say until you get a crash)… but I forgot about the closure size). It might actually be enough to simply target a few libraries, maybe the one you provide are enough to avoid a segfault (or otherwise the postfix solution you propose seems good enough). I don't have time to do it now, but feel free to test @PowerUser64
