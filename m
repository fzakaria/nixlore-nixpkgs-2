From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epick: init at 0.5.1
Date: Mon, 18 Oct 2021 13:35:49 +0000
Message-ID: <142022.rc730928784@nixpkgs.nixlore.dev>
In-Reply-To: <142022.rc730657328@nixpkgs.nixlore.dev>
References: <142022@nixpkgs.nixlore.dev> <142022.rc730657328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142022#discussion_r730928784
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/epick/default.nix b/pkgs/applications/graphics/epick/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libxkbcommon
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    AppKit
> +    IOKit
> +  ];
> +
> +  postFixup = lib.optionalString stdenv.isLinux ''
> +    patchelf --set-rpath ${lib.makeLibraryPath buildInputs} $out/bin/epick

I tried linking using `NIX_LDFLAGS` with no luck, I think they are loaded at runtime
