From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: fix build
Date: Fri, 13 May 2022 13:16:44 +0000
Message-ID: <172801.rc872390259@nixpkgs.nixlore.dev>
In-Reply-To: <172801.rc872149741@nixpkgs.nixlore.dev>
References: <172801@nixpkgs.nixlore.dev> <172801.rc872149741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172801#discussion_r872390259
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -119,6 +119,7 @@ let
>      # NOTE: this is a stub package to fetch npm dependencies for
>      # ../../applications/video/epgstation
>      epgstation = super."epgstation-../../applications/video/epgstation".override (drv: {
> +      nativeBuildInputs = [ self.node-pre-gyp self.node-gyp-build ];

Yeah, this is exactly why I think they're `buildInputs`. The `native` from `nativeBuildInputs` is not related to "native" compilation, but the fact that it will run with the same architecture as the build platform (e.g.: the platform building the code), that may be different from the host platform (e.g.: the platform that will actually run the code).

Now this difference only matters for cross-compilation AFAIK, but when cross compiling you can build in, say, `aarch64-linux` code from a `x86_64-linux` machine. The way it currently is, it would use `node-pre-gyp` and `node-gyp-build` from `x86_64-linux` to build `aarch64-linux` code and it seems wrong to me.

`nativeBuildInputs` are generally for things that are related to code generation (where the architecture will not matter because the result should be the same), for example `make`.
