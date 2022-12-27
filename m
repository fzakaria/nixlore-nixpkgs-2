From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: init at 1.0.4
Date: Tue, 27 Dec 2022 23:49:06 +0000
Message-ID: <205008.rc1057979878@nixpkgs.nixlore.dev>
In-Reply-To: <205008.patch.54c0e4c4bb09@nixpkgs.nixlore.dev>
References: <205008@nixpkgs.nixlore.dev> <205008.patch.54c0e4c4bb09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205008#discussion_r1057979878
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, wget
> +, Accelerate
> +, CoreGraphics
> +, CoreVideo
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "whisper.cpp";

Ah, there's one small thing, here — you name the binary `whisper-cpp`, not `whisper.cpp`, meaning `nix run` doesn't just work. I suspect the `pname` should be `whisper-cpp` (and then you'll have to change the `repo` to be `whisper.cpp`).
