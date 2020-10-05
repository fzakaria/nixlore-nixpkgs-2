From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logtop: init at 0.7
Date: Mon, 05 Oct 2020 19:38:00 +0000
Message-ID: <99593.rc499827309@nixpkgs.nixlore.dev>
In-Reply-To: <99593.patch.82535188259d@nixpkgs.nixlore.dev>
References: <99593@nixpkgs.nixlore.dev> <99593.patch.82535188259d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99593#discussion_r499827309
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/logtop/default.nix b/pkgs/tools/misc/logtop/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    rev = "a0935ab2e7056feb3e8a90f5129990c9b335a587";
> +    owner = "JulienPalard";
> +    repo  ="logtop";
> +    sha256 = "1f8vk9gybldxvc0kwz38jxmwvzwangsvlfslpsx8zf04nvbkqi12";
> +  };
> +
> +  buildInputs = [ncurses uthash pkg-config];

`pkg-config` is supposed to be in `nativeBuildInputs`. Those are basically dependencies that are not needed for the compiled result, but are executed during the build itself. This is needed for e.g. cross-builds where the build is run on another architecture than the one the package is compiled for. Further details can be found in https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies
