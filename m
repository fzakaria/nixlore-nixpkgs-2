From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacport: fix aarch64-darwin
Date: Sun, 06 Feb 2022 19:14:32 +0000
Message-ID: <147603.rc800221553@nixpkgs.nixlore.dev>
In-Reply-To: <147603.rc759616569@nixpkgs.nixlore.dev>
References: <147603@nixpkgs.nixlore.dev> <147603.rc759616569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147603#discussion_r800221553
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/macport.nix b/pkgs/applications/editors/emacs/macport.nix
> @@ -33,17 +33,19 @@ stdenv.mkDerivation rec {
>    buildInputs = [ ncurses libxml2 gnutls texinfo gettext jansson
>      AppKit Carbon Cocoa IOKit OSAKit Quartz QuartzCore WebKit
>      ImageCaptureCore GSS ImageIO   # may be optional
> -  ];
> +  ] ++ lib.optionals stdenv.isAarch64 [ UniformTypeIdentifiers sigtool ];

@Kloenk please move this into nativeBuildInputs.
