From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenith: add nvidia GPU support
Date: Tue, 08 Jun 2021 18:17:09 +0000
Message-ID: <126097.rc647688435@nixpkgs.nixlore.dev>
In-Reply-To: <126097.patch.fdc5a3792e9d@nixpkgs.nixlore.dev>
References: <126097@nixpkgs.nixlore.dev> <126097.patch.fdc5a3792e9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126097#discussion_r647688435
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zenith/default.nix b/pkgs/tools/system/zenith/default.nix
> @@ -11,12 +18,20 @@ rustPlatform.buildRustPackage rec {
> [...]
>    cargoSha256 = "0c2mk2bcz4qjyqmf11yqhnhy4pqxr77b3c1gvr5jfmjshx4ff7v2";
>  
> +  nativeBuildInputs = lib.optional nvidiaSupport makeWrapper;
>    buildInputs = lib.optionals stdenv.isDarwin [ IOKit ];
>  
> +  postInstall = lib.optionalString nvidiaSupport ''
> +    wrapProgram $out/bin/zenith \
> +      --suffix LD_LIBRARY_PATH : "/run/opengl-driver/lib"

Should `/run/opengl-driver/lib` be `${addOpenGLRunpath.driverLink}/lib`?
