From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: init at 1.0.4
Date: Sat, 24 Dec 2022 00:11:20 +0000
Message-ID: <205008.rc1056695666@nixpkgs.nixlore.dev>
In-Reply-To: <205008.patch.54c0e4c4bb09@nixpkgs.nixlore.dev>
References: <205008@nixpkgs.nixlore.dev> <205008.patch.54c0e4c4bb09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205008#discussion_r1056695666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildInputs = [ SDL2 ] ++ lib.optionals stdenv.isDarwin [ Accelerate CoreGraphics CoreVideo ];
> +
> +  buildPhase = ''
> +    make main
> +    make stream
> +  '';

Why not use makeFlags?
