From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Wed, 17 Jan 2024 10:13:02 +0000
Message-ID: <209941.rc1455156484@nixpkgs.nixlore.dev>
In-Reply-To: <209941.patch.f8e3db9df1bb@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.patch.f8e3db9df1bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1455156484
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mlt/default.nix b/pkgs/development/libraries/mlt/default.nix
> @@ -94,7 +100,7 @@ stdenv.mkDerivation rec {
>      SDL
>    ] ++ lib.optionals enableSDL2 [
>      SDL2
> -  ];
> +  ] ++ lib.optionals enableGlaxnimate glaxnimate.buildInputs;

I think this doesn't quite work as intended anymore. Maybe the issue is that this unconditionally adds `qtbase` and other qt packages, but `mlt` can only deal with them when `qt != null` in the inputs. Maybe throw an error if `enableGlaxnimate = true && qt == null`?
