From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] svt-av1: init at 0.8.6 // ffmpeg-full: enable svt-av1
Date: Fri, 04 Dec 2020 06:17:59 +0000
Message-ID: <104195.rc535862417@nixpkgs.nixlore.dev>
In-Reply-To: <104195.patch.30a7b0a70995@nixpkgs.nixlore.dev>
References: <104195@nixpkgs.nixlore.dev> <104195.patch.30a7b0a70995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104195#discussion_r535862417
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/svt-av1/default.nix b/pkgs/tools/video/svt-av1/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "AOMediaCodec";
> +    repo = "SVT-AV1";
> +    rev = "v${version}";
> +    sha256 = "1gfxdmdql090p7c8ln1z344g467l41p45287lmwy590hv8gw6bfg";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ yasm ];

`yasm` should be in `nativeBuildInputs`, Their build system does support `nasm` and I would strongly recommend it over yasm.
