From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Wed, 22 Nov 2023 18:02:21 +0000
Message-ID: <259068.rc1402489570@nixpkgs.nixlore.dev>
In-Reply-To: <259068.patch.b77b6d1bf8b4@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.patch.b77b6d1bf8b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1402489570
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
> @@ -31,27 +34,42 @@ buildPythonPackage rec {
> [...]
> +    name = "ffmpeg";
> +    paths = [
> +      ffmpeg-full.bin
> +      ffmpeg-full.dev
> +      ffmpeg-full.lib
> +    ];
> +  };
> +

This should declared in a `let` binding to avoid passing it as an argument to the builder.
