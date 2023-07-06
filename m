From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Thu, 06 Jul 2023 01:15:02 +0000
Message-ID: <217428.rc1253807257@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1200877736@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1200877736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1253807257
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/cc.nix b/pkgs/development/compilers/emscripten/cc.nix
> @@ -0,0 +1,55 @@
> [...]
> +    inherit targetPrefix nodejs emscripten;
> +  };
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [ makeWrapper ];

Thanks! I missed your comment and wasted a few hours finding this bug.
