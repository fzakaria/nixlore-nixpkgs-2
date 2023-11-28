From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Tue, 28 Nov 2023 01:20:23 +0000
Message-ID: <259068.rc1406963827@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1402489570@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1402489570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1406963827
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

I apologize, I must have misread the file when I last reviewed it because I thought this was declared and then referenced as a `nativeBuildInput` or `buildInput`.

You're correct; the `let` binding here doesn't matter -- the goal is to set the environment variable `FFMPEG_ROOT` (per the comment you have) and as it isn't referenced elsewhere in the expression, a `let` binding doesn't help.
