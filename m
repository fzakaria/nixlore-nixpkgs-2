From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: fix build
Date: Fri, 13 May 2022 13:34:35 +0000
Message-ID: <172801.rc872407237@nixpkgs.nixlore.dev>
In-Reply-To: <172801.rc872149741@nixpkgs.nixlore.dev>
References: <172801@nixpkgs.nixlore.dev> <172801.rc872149741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172801#discussion_r872407237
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

>  The way it currently is, it would use `node-pre-gyp` and `node-gyp-build` from x86_64-linux to build aarch64-linux code 

Isn't this correct behavior? `node-pre-gyp` and `node-gyp-build` runs at build time, so it has to be targeted for the build platform, not the run-time platform.
