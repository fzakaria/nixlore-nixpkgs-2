From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: init at 4.9.0
Date: Wed, 18 Aug 2021 22:59:27 +0000
Message-ID: <134627.rc691659416@nixpkgs.nixlore.dev>
In-Reply-To: <134627.rc691618024@nixpkgs.nixlore.dev>
References: <134627@nixpkgs.nixlore.dev> <134627.rc691618024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134627#discussion_r691659416
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ++ (if buildBpf then [] else ["-DOSQUERY_BUILD_BPF=OFF"]);
> +
> +  installPhase = ''
> +    mkdir dist
> +    export DESTDIR="$(pwd)/dist"
> +    cmake --build . --target install
> +    cp -r ./dist/$out $out
> +  '';

the default install phase installs a bunch of other files such as files for other package managers. This removes those, i am unsure if this can be configured.
