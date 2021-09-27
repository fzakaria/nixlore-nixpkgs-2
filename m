From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 318e069
Date: Mon, 27 Sep 2021 20:35:37 +0000
Message-ID: <134921.rc717026124@nixpkgs.nixlore.dev>
In-Reply-To: <134921.patch.5fbe2575c938@nixpkgs.nixlore.dev>
References: <134921@nixpkgs.nixlore.dev> <134921.patch.5fbe2575c938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134921#discussion_r717026124
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ gtk3 glib gdk-pixbuf cairo pango dbus ]
> +  ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
> +    AppKit CoreFoundation CoreGraphics CoreText CoreVideo
> +    Foundation MediaPlayer QuartzCore Security ]);

can you please inherit these inside `all-packages.nix`?
```suggestion
    ++ lib.optionals stdenv.isDarwin [
      AppKit CoreFoundation CoreGraphics CoreText CoreVideo
      Foundation MediaPlayer QuartzCore Security
    ];
```
