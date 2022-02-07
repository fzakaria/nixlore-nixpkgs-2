From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Mon, 07 Feb 2022 10:46:19 +0000
Message-ID: <140777.rc800528850@nixpkgs.nixlore.dev>
In-Reply-To: <140777@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#discussion_r800528850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ffmpeg/ffmpeg-swscale.nix b/pkgs/development/ocaml-modules/ffmpeg/ffmpeg-swscale.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildDunePackage, dune-configurator, pkg-config, fetchFromGitHub
> +, ffmpeg-base ? import ./base.nix { inherit lib fetchFromGitHub; }

```suggestion
, ffmpeg-base ? callPackage ./base.nix { }
```
Also if ffmpeg-base is provided all the time we can remove the `? ...` part.
