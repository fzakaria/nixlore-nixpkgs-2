From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Ocaml packages fix build on darwin
Date: Thu, 05 Jan 2023 03:53:01 +0000
Message-ID: <209132.rc1062088799@nixpkgs.nixlore.dev>
In-Reply-To: <209132.patch.699b87b8a420@nixpkgs.nixlore.dev>
References: <209132@nixpkgs.nixlore.dev> <209132.patch.699b87b8a420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209132#discussion_r1062088799
X-GitHub-Login: Et7f3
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

I am unsure what is best split list or not ? ++ on this line or the line before
