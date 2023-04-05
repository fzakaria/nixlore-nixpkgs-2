From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tracy: fix build on macos (fixes #223469)
Date: Wed, 05 Apr 2023 22:52:43 +0000
Message-ID: <223835.rc1159100295@nixpkgs.nixlore.dev>
In-Reply-To: <223835.patch.b508af56273c@nixpkgs.nixlore.dev>
References: <223835@nixpkgs.nixlore.dev> <223835.patch.b508af56273c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223835#discussion_r1159100295
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tracy/default.nix b/pkgs/development/tools/tracy/default.nix
> @@ -1,25 +1,29 @@
> [...]
> +
>    nativeBuildInputs = [ pkg-config ];
>  
>    buildInputs = [ glfw capstone ]
>      ++ lib.optionals stdenv.isDarwin [ Carbon AppKit freetype ]
> -    ++ lib.optionals stdenv.isLinux [ gtk3 tbb dbus ];
> +    ++ lib.optionals (stdenv.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") [ darwin.apple_sdk.frameworks.UniformTypeIdentifiers ]
> +    ++ lib.optionals stdenv.isLinux [ tbb dbus pkgs.hicolor-icon-theme freetype ];

`pkgs.hicolor-icon-theme` doesn't look right. Anyway, I can fix this for you tomorrow or next Monday.
