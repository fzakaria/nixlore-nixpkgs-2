From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages: migrate away from ffmpeg_3
Date: Sat, 01 May 2021 18:45:16 +0000
Message-ID: <121257.rc624549109@nixpkgs.nixlore.dev>
In-Reply-To: <121257.patch.b639c57aaa83@nixpkgs.nixlore.dev>
References: <121257@nixpkgs.nixlore.dev> <121257.patch.b639c57aaa83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121257#discussion_r624549109
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio-ffmpeg/default.nix b/pkgs/development/python-modules/imageio-ffmpeg/default.nix
> @@ -1,29 +1,38 @@
> [...]
> +  patches = [
> +    (substituteAll {
> +      src = ./ffmpeg-path.patch;
> +      ffmpeg = "${ffmpeg}/bin/ffmpeg";
> +    })
> +  ];
> +
> +  checkPhase = ''

Should probably run the preCheck and postCheck hooks.
