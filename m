From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Mon, 04 Jul 2022 19:58:06 +0000
Message-ID: <174634.rc913248165@nixpkgs.nixlore.dev>
In-Reply-To: <174634.patch.de1d98cabef2@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev> <174634.patch.de1d98cabef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r913248165
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/vite/default.nix b/pkgs/applications/science/misc/vite/default.nix
> @@ -1,33 +1,19 @@
> [...]
> -    ln -sv "${externals}" externals
> -  '';
> -
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ qt4 libGLU libGL ];
> -
> -  NIX_LDFLAGS = "-lGLU";
> +  buildInputs = [ qttools qtbase qtcharts libGLU libGL glm glew ];

Most probably `qttools` should be in `nativeBuildInputs`.
