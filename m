From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pugixml: 1.9 -> 1.10
Date: Fri, 06 Nov 2020 19:51:04 +0000
Message-ID: <102926.rc518969538@nixpkgs.nixlore.dev>
In-Reply-To: <102926.patch.35632a4b96c5@nixpkgs.nixlore.dev>
References: <102926@nixpkgs.nixlore.dev> <102926.patch.35632a4b96c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102926#discussion_r518969538
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pugixml/default.nix b/pkgs/development/libraries/pugixml/default.nix
> @@ -1,34 +1,41 @@
> [...]
>  
> -  nativeBuildInputs = [ cmake ];
> +  checkInputs = [ check ];
>  
> -  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if shared then "ON" else "OFF"}" ];
> +  # Hack to be able to run the test, broken because we use
> +  # CMAKE_SKIP_BUILD_RPATH to avoid cmake resetting rpath on install
> +  preBuild = if stdenv.isDarwin then ''

if this is specific for tests, please do `preCheck` to avoid this affecting the build or install
