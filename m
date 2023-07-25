From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Tue, 25 Jul 2023 05:56:07 +0000
Message-ID: <245184.rc1273031040@nixpkgs.nixlore.dev>
In-Reply-To: <245184.patch.41cd030665cf@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.patch.41cd030665cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1273031040
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/audiobookshelf/default.nix b/pkgs/servers/audiobookshelf/default.nix
> @@ -28,7 +28,7 @@ let
>    };
>  
>    wrapper = import ./wrapper.nix {
> -    inherit stdenv ffmpeg-full tone pname nodejs;
> +    inherit stdenv ffmpeg-full tone pname nodejs getopt;

`getopt` tends to not be installed on most systems, they tend to use the `util-linux` implementation. I think it's better to use the `util-linux` package here instead.
