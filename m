From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Fri, 29 Jul 2022 14:17:11 +0000
Message-ID: <180732.rc933320045@nixpkgs.nixlore.dev>
In-Reply-To: <180732.rc932591568@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.rc932591568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r933320045
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gl3w/default.nix b/pkgs/development/libraries/gl3w/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "skaslev";
> +    repo = pname;
> +    rev = "5f8d7fd191ba22ff2b60c1106d7135bb9a335533";
> +    hash = "sha256-qV/PZmaP5iCHhIzTA2bE4d1RMB6LzRbTsB5gWVvi9bU=";
> +  };
> +
> +  nativeBuildInputs = [ python3 cmake ];
> +  propagatedBuildInputs = [ libglvnd.dev libGLU.dev ];

I went ahead and added a comment explaining the need for that line as well (in case someone stumbles across it later and wonders why that's there). It's definitely not an ideal way for upstream to be handling that though (they're basically patching in an extra C file to your executable when you do `target_link_libraries([...] PRIVATE gl3w)` in CMake)
