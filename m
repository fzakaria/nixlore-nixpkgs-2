From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Ocaml packages fix build on darwin
Date: Mon, 09 Jan 2023 14:03:18 +0000
Message-ID: <209132.rc1064673747@nixpkgs.nixlore.dev>
In-Reply-To: <209132.rc1062088799@nixpkgs.nixlore.dev>
References: <209132@nixpkgs.nixlore.dev> <209132.rc1062088799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209132#discussion_r1064673747
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ffmpeg/ffmpeg-avdevice.nix b/pkgs/development/ocaml-modules/ffmpeg/ffmpeg-avdevice.nix
> @@ -11,7 +19,8 @@ buildDunePackage {
>    inherit (ffmpeg-base) version src useDune2;
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ dune-configurator ];
> +  buildInputs = [ dune-configurator ]
> +    ++ lib.optionals stdenv.isDarwin [ AppKit AudioToolbox Cocoa CoreImage ForceFeedback OpenGL VideoToolbox ];

Both are perfect for me.
