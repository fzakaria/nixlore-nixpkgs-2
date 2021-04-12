From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk.frameworks: cleanup, add missing frameworks, fix dependency structure
Date: Mon, 12 Apr 2021 18:12:33 +0000
Message-ID: <118906.rc611849864@nixpkgs.nixlore.dev>
In-Reply-To: <118906.rc611213321@nixpkgs.nixlore.dev>
References: <118906@nixpkgs.nixlore.dev> <118906.rc611213321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118906#discussion_r611849864
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
> @@ -7,109 +7,121 @@
> [...]
>    AGL                     = { inherit Carbon OpenGL; };
>    AVFoundation            = { inherit ApplicationServices CoreGraphics CoreMedia MediaToolbox; };
> -  AVKit                   = {};
> -  Accounts                = {};
> -  AddressBook             = { inherit libobjc Carbon ContactsPersistence; };
> +  AVKit                   = { inherit AppKit; };
> +  Accounts                = { inherit Foundation; };
> +  AddressBook             = { inherit libobjc Carbon ContactsPersistence Cocoa; };

Done.
