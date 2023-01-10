From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sketchybar: 2.8.2 -> 2.12.3
Date: Tue, 10 Jan 2023 15:18:54 +0000
Message-ID: <209260.rc1065912502@nixpkgs.nixlore.dev>
In-Reply-To: <209260.patch.b31bb0e1d144@nixpkgs.nixlore.dev>
References: <209260@nixpkgs.nixlore.dev> <209260.patch.b31bb0e1d144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209260#discussion_r1065912502
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sketchybar/default.nix b/pkgs/os-specific/darwin/sketchybar/default.nix
> @@ -10,16 +10,16 @@ in
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-GmM+0h6xxUzW2kpTDZWAiqJAXoQgdsJRlNbvsuxKmZ8=";
> +    sha256 = "sha256-EPpD1QuJXFFwWcs1gmhjf9zm6mkEM72Zr8NOAAgxI4I=";
>    };
>  
> -  buildInputs = [ Carbon Cocoa SkyLight ]
> +  buildInputs = [ Carbon Cocoa DisplayServices SkyLight ]
>      ++ lib.optionals (stdenv.system == "x86_64-darwin") [ memstreamHook ];

Is `memstreamHook` still necessary when using `darwin.apple_sdk_11_0.callPackage`?
