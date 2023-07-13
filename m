From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enkei: init at 0.9.3
Date: Thu, 13 Jul 2023 20:27:50 +0000
Message-ID: <233095.rc1263024040@nixpkgs.nixlore.dev>
In-Reply-To: <233095@nixpkgs.nixlore.dev>
References: <233095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233095#discussion_r1263024040
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/enkei/default.nix b/pkgs/tools/wayland/enkei/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ] ++ libdeps;
> +  buildInputs = [
> +  ];
> +
> +  PKG_CONFIG_PATH = lib.strings.makeSearchPath "lib/pkgconfig" libdeps; # why is this necessary to do manually?! (thought it was automagic?)

buildRustPackage has strictDeps enabled so lib deps in nativeBuildInputs(unless needed for building buildtime tools when cross-compiling) won't work.
```suggestion
  buildInputs = [ wayland libGL glibc cairo ];
```
this will work
