From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: fix build
Date: Fri, 13 May 2022 11:38:21 +0000
Message-ID: <172801.rc872307280@nixpkgs.nixlore.dev>
In-Reply-To: <172801.rc872149741@nixpkgs.nixlore.dev>
References: <172801@nixpkgs.nixlore.dev> <172801.rc872149741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172801#discussion_r872307280
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -119,6 +119,7 @@ let
>      # NOTE: this is a stub package to fetch npm dependencies for
>      # ../../applications/video/epgstation
>      epgstation = super."epgstation-../../applications/video/epgstation".override (drv: {
> +      nativeBuildInputs = [ self.node-pre-gyp self.node-gyp-build ];

`node-pre-gyp` and `node-gyp-build` are used at build time for compiling native binaries, so I thought it belonged to `nativeBuildInputs`.
