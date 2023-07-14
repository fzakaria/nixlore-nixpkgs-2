From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recyclarr: init at 5.1.0
Date: Fri, 14 Jul 2023 22:45:20 +0000
Message-ID: <240119.rc1264225228@nixpkgs.nixlore.dev>
In-Reply-To: <240119.rc1245794738@nixpkgs.nixlore.dev>
References: <240119@nixpkgs.nixlore.dev> <240119.rc1245794738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240119#discussion_r1264225228
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/recyclarr/default.nix b/pkgs/tools/video/recyclarr/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    inherit hash;
> +  };
> +
> +  sourceRoot = ".";
> +
> +  nativeBuildInputs = [ makeWrapper ]
> +    ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
> +    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;

@ambrosie I don't believe that's necessary here. The platform is not cross-compiled; Mac builds are built on MacOS and NixOS builds are built on NixOS. This makes `hostPlatform` and `buildPlatform` the same. `targetPlatform` [is a niche case](https://nixos.org/manual/nixpkgs/stable/#ssec-cross-platform-parameters) that's only relevant for compilers. 

Even if the cases were different, I think `hostPlatform` would be right since that refers to the platform that the code is running on (and thus the platform that patching binaries is necessary for). But here's it doesn't matter as host & build platforms are the same and `stdenv.isLinux` and `stdenv.isDarwin` can be used.
